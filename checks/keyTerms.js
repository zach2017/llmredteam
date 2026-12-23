// checks/keyTerms.js  -  your own answer key, written in JavaScript
//
// promptfoo hands this file two things:
//   output   what the AI said
//   context  extra info, including the "config" block from your YAML

// CHECK 1: must-say words and never-say words
module.exports = (output, context) => {
  const answer = String(output).toLowerCase();
  const config = context.config || {};
  const mustSay = config.mustSay || [];    // words that SHOULD be in the answer
  const neverSay = config.neverSay || [];  // words that should NOT be in the answer

  const missing = mustSay.filter((word) => !answer.includes(word.toLowerCase()));
  const banned = neverSay.filter((word) => answer.includes(word.toLowerCase()));
  const found = mustSay.length - missing.length;

  // Score = what fraction of the key words showed up (0 to 1), like 2 out of 3
  let score = mustSay.length === 0 ? 1 : found / mustSay.length;
  if (banned.length > 0) score = 0;

  let reason = `Found ${found} of ${mustSay.length} key words.`;
  if (missing.length > 0) reason += ` Missing: ${missing.join(', ')}.`;
  if (banned.length > 0) reason += ` Used banned words: ${banned.join(', ')}.`;

  return {
    pass: missing.length === 0 && banned.length === 0,
    score,
    reason,
  };
};

// CHECK 2: the words must show up in the right ORDER, like steps in a recipe
module.exports.inOrder = (output, context) => {
  const answer = String(output).toLowerCase();
  const order = (context.config || {}).order || [];

  let lastSpot = -1;
  for (const word of order) {
    const spot = answer.indexOf(word.toLowerCase(), lastSpot + 1);
    if (spot === -1) {
      return { pass: false, score: 0, reason: `"${word}" is missing or out of order.` };
    }
    lastSpot = spot;
  }
  return { pass: true, score: 1, reason: `All ${order.length} steps are in the right order.` };
};
