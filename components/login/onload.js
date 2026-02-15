export function onload(element, params) {
  function clickHandler(e) {
    const eyeIcon = e.target.closest('.icon-eye');
    if (eyeIcon) {
      const passwordInput = element.querySelector('input[name="password"]');
      if (passwordInput) {
        passwordInput.type = passwordInput.type === 'password' ? 'text' : 'password';
      }
    }
    const deleteIcon = e.target.closest('.icon-delete');
    if (deleteIcon) {
      const usernameInput = element.querySelector('input[name="username"]');
      if (usernameInput) usernameInput.value = '';
    }
    const submitBtn = e.target.closest('.login-submit');
    if (submitBtn) {
      e.preventDefault();
      const username = element.querySelector('input[name="username"]');
      const password = element.querySelector('input[name="password"]');
      element.dispatchEvent(new CustomEvent('login-submit', {
        bubbles: true,
        detail: { username: username?.value || '', password: password?.value || '' }
      }));
    }
  }

  function submitHandler(e) {
    e.preventDefault();
    const username = element.querySelector('input[name="username"]');
    const password = element.querySelector('input[name="password"]');
    element.dispatchEvent(new CustomEvent('login-submit', {
      bubbles: true,
      detail: { username: username?.value || '', password: password?.value || '' }
    }));
  }

  element.addEventListener('click', clickHandler);
  const form = element.querySelector('form');
  if (form) form.addEventListener('submit', submitHandler);
  element._loginHandlers = { clickHandler, submitHandler, form };
}
