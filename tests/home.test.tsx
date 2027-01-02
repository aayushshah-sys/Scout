import { renderToStaticMarkup } from "react-dom/server";
import { expect, test } from "vitest";
import HomePage from "../src/app/page";

test("the home page shows the Scout name", () => {
  expect(renderToStaticMarkup(<HomePage />)).toContain("<h1>Scout</h1>");
});
