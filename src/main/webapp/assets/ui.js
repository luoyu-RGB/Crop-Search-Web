document.addEventListener('DOMContentLoaded', function () {
  document.querySelectorAll('form').forEach(function (form) {
    form.addEventListener('submit', function (event) {
      if (form.dataset.uiSubmitting === 'true') {
        event.preventDefault();
        return;
      }
      var submitter = event.submitter || form.querySelector('button[type="submit"], button:not([type])');
      if (!submitter || submitter.disabled || submitter.dataset.uiLoading === 'true') return;

      // Let other submit listeners, including client-side validation, cancel first.
      queueMicrotask(function () {
        if (event.defaultPrevented || form.dataset.uiSubmitting === 'true') return;
        form.dataset.uiSubmitting = 'true';
        submitter.dataset.uiLoading = 'true';
        submitter.classList.add('is-loading');
        submitter.setAttribute('aria-busy', 'true');
        submitter.setAttribute('aria-disabled', 'true');
        submitter.setAttribute('aria-label', '正在提交');
      });
    });
  });
});
