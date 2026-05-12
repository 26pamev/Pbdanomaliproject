import { GoogleGenAI, Type } from "@google/genai";

const apiKey = "AIzaSyDhGNny20VVF_YLT3TZZf3tqWmPQXRUyaU";
const ai = new GoogleGenAI({ apiKey });

async function test() {
  try {
    const response = await ai.models.generateContent({
      model: "gemini-2.5-flash",
      contents: "Hello"
    });
    console.log("SUCCESS:", response.text);
  } catch(e) {
    console.error("FAIL:", e);
  }
}
test();
