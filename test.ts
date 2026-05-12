import { analyzePoliticalCandidate } from './src/services/analysisService.js';

async function test() {
  try {
    const res = await analyzePoliticalCandidate("Prabowo", "Presiden", "DKI Jakarta");
    console.log(res);
  } catch(e) {
    console.error(e);
  }
}
test();
