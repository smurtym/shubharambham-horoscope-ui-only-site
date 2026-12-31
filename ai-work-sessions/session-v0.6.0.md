# Session log — v0.6.0 (2026-12-31) — S3 deployment script

`work-assignment/v0.6.0.txt` requested a root-level shell script that validates its
environment and copies the current directory to S3. See decision #56 in `Decisions.md`.

## Running the script

Install the AWS CLI and export `AWS_ACCESS_KEY_ID` and `AWS_SECRET_ACCESS_KEY`. Include
`AWS_SESSION_TOKEN` when using temporary credentials. From the repository root, run
the following with your bucket or prefix and region.

```sh
AWS_REGION=us-east-1 S3_PATH=s3://example-bucket/horoscope ./deploy.sh
```

`AWS_DEFAULT_REGION` also works when `AWS_REGION` is unset or empty. The source is the
shell's current directory. Matching S3 keys are overwritten, and other keys are left
in place. The v0.6.0 release also bumps the asset URLs on both pages.

## Verification

- `bash -n` and `node --check` passed for the deploy script and site scripts respectively.
- Missing and empty inputs and a malformed S3 URI exited before calling AWS. A simulated
  CLI failure propagated its exit status.
- The installed AWS CLI dry run listed the site and nested assets under the destination
  prefix and skipped workspace metadata. A second dry run covered a bucket root, the
  `AWS_DEFAULT_REGION` fallback, and passing through `AWS_SESSION_TOKEN`.
- A headless Swiss Ephemeris calculation passed for the Hyderabad sample. The sandbox
  blocked the browser and local upload endpoint checks, and approval to rerun them
  outside it was declined. Verification used placeholder credentials and a dry run.

## Git state

`v0.6.0` is based on `v0.5.6` and tracks `origin/v0.6.0`. The assignment is recorded in
the first commit, and the implementation and handoff are recorded in the second.
