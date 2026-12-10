const crypto = require('crypto');


// =========================================================
// ENCRYPTION CONFIGURATION
// =========================================================

const ALGORITHM = 'aes-256-gcm';

const ENCRYPTION_KEY =
    process.env.ENCRYPTION_KEY;


// =========================================================
// VALIDATE ENCRYPTION KEY
// =========================================================

const getEncryptionKey = () => {

    if (!ENCRYPTION_KEY) {
        throw new Error(
            'ENCRYPTION_KEY is not configured in environment variables'
        );
    }

    const keyBuffer =
        Buffer.from(
            ENCRYPTION_KEY,
            'hex'
        );

    if (keyBuffer.length !== 32) {
        throw new Error(
            'ENCRYPTION_KEY must be a 64-character hexadecimal string'
        );
    }

    return keyBuffer;
};


// =========================================================
// ENCRYPT
// =========================================================

const encrypt = (value) => {

    if (
        value === null ||
        value === undefined
    ) {
        throw new Error(
            'Value to encrypt is required'
        );
    }

    const key =
        getEncryptionKey();


    // -----------------------------------------------------
    // Generate unique IV for every value
    // -----------------------------------------------------

    const iv =
        crypto.randomBytes(12);


    // -----------------------------------------------------
    // Create cipher
    // -----------------------------------------------------

    const cipher =
        crypto.createCipheriv(
            ALGORITHM,
            key,
            iv
        );


    // -----------------------------------------------------
    // Encrypt value
    // -----------------------------------------------------

    let encrypted =
        cipher.update(
            String(value),
            'utf8',
            'hex'
        );

    encrypted +=
        cipher.final('hex');


    // -----------------------------------------------------
    // Authentication tag
    // -----------------------------------------------------

    const authTag =
        cipher.getAuthTag();


    // -----------------------------------------------------
    // Store:
    // IV + Auth Tag + Cipher Text
    // -----------------------------------------------------

    return [
        iv.toString('hex'),
        authTag.toString('hex'),
        encrypted
    ].join(':');
};


// =========================================================
// DECRYPT
// =========================================================

const decrypt = (encryptedValue) => {

    if (
        !encryptedValue ||
        typeof encryptedValue !== 'string'
    ) {
        throw new Error(
            'Encrypted value is required'
        );
    }

    const key =
        getEncryptionKey();


    // -----------------------------------------------------
    // Split stored value
    // -----------------------------------------------------

    const parts =
        encryptedValue.split(':');


    if (parts.length !== 3) {
        throw new Error(
            'Invalid encrypted value format'
        );
    }


    const [
        ivHex,
        authTagHex,
        encryptedHex
    ] = parts;


    // -----------------------------------------------------
    // Convert buffers
    // -----------------------------------------------------

    const iv =
        Buffer.from(
            ivHex,
            'hex'
        );

    const authTag =
        Buffer.from(
            authTagHex,
            'hex'
        );

    const encrypted =
        Buffer.from(
            encryptedHex,
            'hex'
        );


    // -----------------------------------------------------
    // Create decipher
    // -----------------------------------------------------

    const decipher =
        crypto.createDecipheriv(
            ALGORITHM,
            key,
            iv
        );


    // -----------------------------------------------------
    // Set authentication tag
    // -----------------------------------------------------

    decipher.setAuthTag(
        authTag
    );


    // -----------------------------------------------------
    // Decrypt
    // -----------------------------------------------------

    let decrypted =
        decipher.update(
            encrypted,
            undefined,
            'utf8'
        );

    decrypted +=
        decipher.final('utf8');


    return decrypted;
};


// =========================================================
// EXPORT
// =========================================================

module.exports = {
    encrypt,
    decrypt
};