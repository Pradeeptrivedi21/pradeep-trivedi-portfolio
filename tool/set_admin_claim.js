#!/usr/bin/env node
/**
 * One-off CLI script to grant the { admin: true } custom claim to a Firebase Auth user.
 *
 * Usage:
 *   GOOGLE_APPLICATION_CREDENTIALS=/path/to/service-account.json \
 *     node tool/set_admin_claim.js admin@example.com
 *
 * Or pass FIREBASE_SERVICE_ACCOUNT_PATH instead of GOOGLE_APPLICATION_CREDENTIALS.
 * Never commit service-account JSON files to version control.
 */

const fs = require('fs');
const path = require('path');
const admin = require('firebase-admin');

async function main() {
  const email = process.argv[2];
  if (!email) {
    console.error('Usage: node tool/set_admin_claim.js <user-email>');
    process.exit(1);
  }

  const keyPath =
    process.env.FIREBASE_SERVICE_ACCOUNT_PATH ||
    process.env.GOOGLE_APPLICATION_CREDENTIALS;

  if (!keyPath) {
    console.error(
      'Error: Set FIREBASE_SERVICE_ACCOUNT_PATH or GOOGLE_APPLICATION_CREDENTIALS to your service-account JSON file.'
    );
    process.exit(1);
  }

  const resolvedPath = path.resolve(keyPath);
  if (!fs.existsSync(resolvedPath)) {
    console.error(`Error: Service-account file not found at ${resolvedPath}`);
    process.exit(1);
  }

  const serviceAccount = JSON.parse(fs.readFileSync(resolvedPath, 'utf8'));

  admin.initializeApp({
    credential: admin.credential.cert(serviceAccount),
  });

  const user = await admin.auth().getUserByEmail(email.trim());
  await admin.auth().setCustomUserClaims(user.uid, { admin: true });

  console.log(`Successfully set { admin: true } claim for ${user.email} (uid: ${user.uid}).`);
  console.log('The user must sign out and sign back in (or refresh their ID token) for the claim to take effect.');
}

main().catch((err) => {
  console.error('Failed to set admin claim:', err.message || err);
  process.exit(1);
});
