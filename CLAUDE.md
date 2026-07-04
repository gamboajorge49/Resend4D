# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this project is

Resend4D is a Delphi library that wraps the [Resend](https://resend.com) email API. It ships as a Delphi runtime package (`Resend4Delphi.dpk`) with no external dependencies beyond the RTL and `RESTComponents`.

## Building

Open and build projects through the Delphi IDE (RAD Studio). The project group `Resend4D.groupproj` contains all three sub-projects:

- `src/Resend4Delphi.dproj` — the runtime package
- `test/Resend4DTests.dproj` — the DUnit test runner (Win32/Debug)
- `Demo/Demo.dproj` — the VCL demo application

There is no command-line build script; compilation is done inside the IDE.

## Running tests

Tests use the DUnit framework with `GUITestRunner`. Build and run `test/Resend4DTests.dproj`; a VCL window opens listing all test cases. Tests are entirely offline — they use `TMockResendHttpClient` and never hit the real Resend API.

To add a test: add a published method to an existing `TTestCase` subclass in `test/uResend4DTests.pas` and register the suite via `RegisterTest` in the `initialization` section if adding a new class.

## Architecture

### Source units (`src/`)

**`Resend4D.Types`** — pure data layer. Defines:
- `TEmailMessage` — outgoing email; call `ToJson` to serialize it. `Headers` is excluded from auto-marshalling and currently not emitted by `ToJson`.
- `TEmailResponse` — parsed response from send/retrieve; has a `CreateFromJson` class factory.
- `TEmailListResponse` — wraps a `data` array of `TEmailResponse` objects with a `HasMore` flag.

**`Resend4D`** — HTTP and client layer. Defines:
- `IResendHttpClient` — interface with `Get` and `Post` methods. Inject a custom implementation to replace real HTTP (used by tests with `TMockResendHttpClient`).
- `TResendHttpClient` — concrete implementation using `System.Net.HttpClient`; hits `https://api.resend.com`.
- `TResendClient` — main entry point. Accepts an optional `IResendHttpClient` in its constructor (defaults to `TResendHttpClient`). Exposes four operations: `EmailSend`, `BatchEmailSend`, `EmailRetrieve`, `EmailList`.

### Ownership rules

Callers are responsible for freeing all returned objects:
- `EmailSend` → caller frees the returned `TEmailResponse`
- `BatchEmailSend` → caller frees the returned `TObjectList<TEmailResponse>` (owns its items)
- `EmailRetrieve` → caller frees the returned `TEmailResponse`
- `EmailList` → caller frees the returned `TEmailListResponse` (owns its `Data` items)

### Events

`TResendClient` exposes four email-specific `of object` events fired around single and batch sends: `OnBeforeSendMail`, `OnAfterSendMail`, `OnBeforeSendMailBatch`, `OnAfterSendMailBatch`. Batch before-events fire during JSON construction (before the HTTP call); after-events fire once per response, after the batch response is parsed.

It also exposes two generic, transport-level events fired around every HTTP call made by any client method: `OnBeforeRequest(Sender, AMethod, AResource, ARequestBody)` and `OnAfterRequest(Sender, AMethod, AResource, ARequestBody, AResponseBody)`. These are implemented via `TResendHttpClientInterceptor`, an internal `IResendHttpClient` decorator that `TResendClient` wraps around whichever HTTP client it's given (real or injected mock), so new API methods get the hooks for free without needing to fire them manually. `OnAfterRequest` only fires on success — `Get`/`Post`/`Patch`/`Delete` raise an exception on a non-2xx response, which skips it.

### JSON parsing

`TEmailResponse.CreateFromJson` and `TEmailListResponse.CreateFromJson` do manual parsing (no REST.JSON marshalling) because the response shape doesn't map cleanly to object fields (nullable arrays, nested `data` wrapper). When extending response types, follow the same manual pattern rather than adding `[JSONName]` attributes.

## Package manager

`boss.json` is present (BOSS package manager) but currently has no declared dependencies. The library relies only on built-in Delphi RTL/VCL units.
