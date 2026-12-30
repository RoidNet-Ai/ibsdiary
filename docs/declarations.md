# Store declarations: ibsdiary (final prep 2026-12-30, verify at submission)

Package/bundle: com.roidnet.ibsdiary
English name: IBS Food & Symptom Diary
Arabic name: سجل القولون العصبي والطعام
Privacy: https://roidnet.com/links/app-privacy.html
Terms: https://roidnet.com/links/app-terms.html
Contact email: info@roidnet.com
Website: https://roidnet.com
Store contact phone (Play listing + Apple review fields only, never in app): +905510185488

## Muhammad creation steps (only manual creation items)
- Google Play: Create app, name "IBS Food & Symptom Diary", default language English (United States) en-US, App, Free, tick the declarations. Package binds on Muse's first AAB upload; lifetime products after that upload.
- Apple: New App, iOS, name "IBS Food & Symptom Diary", primary language English (U.S.), bundle ID com.roidnet.ibsdiary (registered by Muse via ASC API), SKU ibsdiary, Full Access.
- Apple App Privacy: Muhammad publishes it himself (9 types below).

## Google Play (manual console answers)
- Type: App. Category: Health & Fitness.
- Tags (verbatim official list, 5 = Play maximum): Medical, Health & fitness, Food & drink, Dieting, Self-help.
- Contains ads: Yes.
- Advertising ID: Yes. Purposes: Advertising or marketing, Analytics, App functionality, Fraud prevention, security, and compliance.
- App access: All functionality is available without restrictions (no account; Pro is a purchase, the free diary is fully usable).
- Target audience: 18 and over. Not designed for children.
- Content rating (IARC) Yes items only: digital-goods purchase Yes; educational content Yes (general dietary information guide). Online content No (all content ships in the app; nothing downloaded or AI-generated). Violence/sex/language/drugs/gambling/location sharing/user interaction: No.
- Health apps declaration (exact Play menu choices): Diseases and conditions management; Nutrition and weight management. Tracking and general dietary information only. Medical device apps: NOT ticked (not a medical device). No diagnosis or treatment claims.
- Financial features: No.
- Data Safety: posted by Muse via Play API from dashboard CSV apps/data-safety/ibsdiary.csv (write-only, POST 204 is evidence; validated blank_ephemeral=0). Selected types: Purchase history (collected, app functionality), Device or other IDs (collected+shared, advertising). Entries stay on device and are not collected.
- Countries: all available for first publish.

## Apple (manual answers)
- Primary category: Health & Fitness. Secondary: Lifestyle.
- App Privacy: Tracking No. 9 data types Not Linked / Tracking No: Device ID, Advertising Data, Product Interaction, Coarse Location, Performance Data, Crash Data, Other Diagnostic Data, User ID, Purchase (dashboard wording; ASC label "Purchase History"). Purposes match PrivacyInfo.xcprivacy in the binary. Muhammad publishes App Privacy himself.
- Age rating: medical/health information is general dietary information with a disclaimer (INFREQUENT_OR_MILD in the API answers); no objectionable content.
- Encryption: ITSAppUsesNonExemptEncryption false in Info.plist.
- China compliance: SECURITY No, AIGENERATE No. Medical device: No.
- Release: automatic after approval (AFTER_APPROVAL), never manual.
- Review notes: store/app_review_notes.txt (filled by workflow, read back).

## UMP / AdMob European message (pre-publication item)
AdMob apps ibsdiary (Android + iOS) are ACTION_REQUIRED and unlinked until the store records exist (audit run 52826570670). The UMP European regulations message cannot be created or published through the AdMob API available to CI (the API exposes apps/ad units read-only for this account route); it is a console step prepared here exactly:
1. AdMob console > Privacy & messaging > European regulations > Create message.
2. Select both apps: ibsdiary Android (com.roidnet.ibsdiary) and ibsdiary iOS (com.roidnet.ibsdiary) after they are linked to the store listings.
3. Consent choices: Consent / Do not consent / Manage options (default Google wording, do not edit text).
4. Publish the message, then confirm status Published for both apps before first production release.
App code already requests non-personalised ads only and shows UMP consent where required; no ATT prompt.
