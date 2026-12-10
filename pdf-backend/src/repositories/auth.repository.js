const db = require('../config/db');

const findUserByUsername = async (username) => {
    const [rows] = await db.execute(
        `
        SELECT
            user_id,
            username,
            password_hash,
            role,
            supplier_id,
            full_name,
            email,
            is_active
        FROM users
        WHERE username = ?
        LIMIT 1
        `,
        [username]
    );

    return rows[0] || null;
};

module.exports = {
    findUserByUsername
};