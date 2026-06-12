const bcrypt = require('bcryptjs');

const password = 'admin123';
const hash = '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYfQs9kKgU6';

bcrypt.compare(password, hash, (err, result) => {
  if (err) {
    console.error('Error:', err);
    return;
  }
  console.log('Password matches:', result);

  // Also create a new hash to verify
  bcrypt.hash(password, 12, (err, newHash) => {
    if (err) {
      console.error('Error:', err);
      return;
    }
    console.log('New hash:', newHash);
  });
});
