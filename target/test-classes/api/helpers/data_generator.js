function fn() {

  function randomEmail() {
    return 'user' + Math.floor(Math.random() * 99999) + '@test.com';
  }

  function randomName() {
    return 'User ' + Math.floor(Math.random() * 99999);
  }

  function randomPassword(length) {
    length = Math.min(length || 10, 15);
    var chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#$%^&*()';
    var pass = Array.from({length}, () => chars[Math.floor(Math.random() * chars.length)]).join('');
    return pass;
  }

  function randomAdministrador() {
    return Math.random() < 0.5 ? "true" : "false";
  }

  return {
    randomEmail: randomEmail,
    randomName: randomName,
    randomPassword: randomPassword,
    randomAdministrador: randomAdministrador
  };
}
