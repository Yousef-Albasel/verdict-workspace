# Google and GitHub sign-in

Verdict uses Supabase Auth with browser PKCE. OAuth client secrets belong in the
Supabase dashboard, never in frontend environment variables. The application reads
Supabase's public Auth settings to enable only configured sign-in options.

## Enable providers in the Verdict project

Open the **Verdict** project (`wsbpvaomlcwttszaccji`), then Authentication → Sign In / Providers.

1. In Google Cloud's Google Auth Platform, create a Web application OAuth client.
   Add the site's origin, and use the Supabase callback below as the authorized
   redirect URI. Configure the consent screen and test users while in testing.
   Enter the client ID and secret in Supabase's Google provider and enable it.
2. In GitHub Developer settings → OAuth Apps, register Verdict, with the website
   URL as homepage and the same callback URL. Enter the client ID and secret in
   Supabase's GitHub provider and enable it.
3. Enable **manual identity linking** in Supabase Authentication settings to allow
   users to connect Google/GitHub from Settings → Security. This links the identity
   to their current user; it does not create a separate workspace.

Provider callback URL (Google/GitHub → Supabase):

```
https://wsbpvaomlcwttszaccji.supabase.co/auth/v1/callback
```

In Supabase Authentication → URL Configuration, allow these app redirects for local development:

```
http://127.0.0.1:3000/?auth=signin
http://127.0.0.1:3000/?auth=link
http://localhost:3000/?auth=signin
http://localhost:3000/?auth=link
```

Add the equivalent HTTPS URLs for your production domain and set the production
Site URL. Start and finish authentication on the same hostname/browser so the PKCE
verifier remains available. Localhost and 127.0.0.1 have separate browser storage.

## What the implementation does

- Email registration collects a display name; role, organization/school, interests,
  and building experience are optional and editable/clearable in Profile.
- Social sign-in uses basic identity only, with no repository, Gmail, or Drive scopes.
- First social sign-in opens Profile when it has not been completed. It can be skipped.
- Security lists current identities, supports linking, and supports disconnecting
  a social identity only when another enabled social identity remains. An email
  identity alone is not treated as proof that a working password has been set.
- Callback errors show safe copy; auth codes and provider errors are removed from
  the URL. Tokens/secrets are not logged by this feature.
- Profile fields are user-editable metadata, never authorization claims. They are
  not automatically sent to the idea assistant or research prompts.

Run `bun scripts/auth-check.ts` in the frontend for offline checks. Complete one
real sign-in and linking test for each provider after enabling them. Both providers
were disabled when the integration was implemented; a full OAuth round trip could
not be verified without that configuration.

Official setup: [Google](https://supabase.com/docs/guides/auth/social-login/auth-google),
[GitHub](https://supabase.com/docs/guides/auth/social-login/auth-github),
[identity linking](https://supabase.com/docs/guides/auth/auth-identity-linking).
