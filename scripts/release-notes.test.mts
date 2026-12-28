// Every commit type cuts a release, so a release holding only that type must still say what changed.
import assert from "node:assert/strict";

import { generateNotes } from "@semantic-release/release-notes-generator";

import config, { commitTypes } from "../release.config.ts";

const SHA_LENGTH = 40;
const generator = "@semantic-release/release-notes-generator";
const entry = config.plugins?.find(
  (plugin) => Array.isArray(plugin) && plugin[0] === generator,
);
assert.ok(Array.isArray(entry), `${generator} is not configured`);

for (const { type } of commitTypes) {
  const notes = await generateNotes(entry[1], {
    cwd: process.cwd(),
    commits: [
      {
        hash: "a".repeat(SHA_LENGTH),
        message: `${type}: change made by a ${type} commit`,
      },
    ],
    lastRelease: { gitTag: "v1.0.0" },
    nextRelease: { gitTag: "v1.0.1", version: "1.0.1" },
    options: { repositoryUrl: "https://github.com/ExaDev/claude-code-action" },
  });
  assert.ok(
    notes.includes(`change made by a ${type} commit`),
    `the notes of a ${type} release list nothing:\n${notes}`,
  );
}
console.log("release notes: ok");
