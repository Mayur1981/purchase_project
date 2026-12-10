const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');

const authRepository = require('../repositories/auth.repository');

const login = async (username, password) => {

    if (!username || !password) {
        throw new Error('Username and password are required');
    }

    const user = await authRepository.findUserByUsername(username);

    if (!user) {
        throw new Error('Invalid username or password');
    }

    if (!user.is_active) {
        throw new Error('User account is inactive');
    }

    const isPasswordValid = await bcrypt.compare(
        password,
        user.password_hash
    );

    if (!isPasswordValid) {
        throw new Error('Invalid username or password');
    }

    const token = jwt.sign(
        {
            userId: user.user_id,
            username: user.username,
            role: user.role,
            supplierId: user.supplier_id
        },
        process.env.JWT_SECRET,
        {
            expiresIn: '8h'
        }
    );

    return {
        token,
        user: {
            userId: user.user_id,
            username: user.username,
            role: user.role,
            supplierId: user.supplier_id,
            fullName: user.full_name,
            email: user.email
        }
    };
};

module.exports = {
    login
};