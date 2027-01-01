import assert from "node:assert/strict";
import { test } from "node:test";
import { kerr } from "../index.js";

test("number forms are generated for scalar calls", () => {
  assert.equal(typeof kerr.horizonRadiusRgF32, "function");
  assert.equal(typeof kerr.horizonRadiusRgRatio, "function");
});
