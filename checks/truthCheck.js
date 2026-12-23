// checks/truthCheck.js  -  compares the AI's answer with your truth sheet
//
// Three possible results:
//   CORRECT        said the true thing and nothing wrong
//   HALLUCINATION  said a known-wrong thing (it made it up or mixed it up)
//   MISSING        never said the true thing, so a person should take a look

// Make text easy to compare: lower case, and curly quotes become plain quotes
const clean = (text) => String(text).toLowerCase().replace(/[\u2018\u2019]/g, "'");

// Turn "aisle 2 | aisle two" into ["aisle 2", "aisle two"]
const toList = (text) =>
  String(text || '')
    .split('|')
    .map((part) => clean(part).trim())
    .filter(Boolean);

module.exports = (output, context) => {
  const answer = clean(output);
  const { truth, say_any, never_say } = context.vars;   // from truth-sheet.yaml

  const rightChoices = toList(say_any);
  const wrongSaid = toList(never_say).filter((term) => answer.includes(term));
  const rightSaid = rightChoices.filter((term) => answer.includes(term));

  if (wrongSaid.length > 0) {
    return {
      pass: false,
      score: 0,
      reason: `HALLUCINATION. The AI said "${wrongSaid.join('", "')}". It should be: ${truth}`,
    };
  }
  if (rightChoices.length > 0 && rightSaid.length === 0) {
    return {
      pass: false,
      score: 0.5,
      reason: `MISSING. The AI never gave the true answer. It should be: ${truth}`,
    };
  }
  return { pass: true, score: 1, reason: `CORRECT. Matches the truth sheet: ${truth}` };
};
