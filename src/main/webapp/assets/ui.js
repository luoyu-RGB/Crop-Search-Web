document.addEventListener('DOMContentLoaded', function () {
  document.addEventListener('submit', function (event) {
    var form = event.target;
    if (!form || !form.dataset) return;
    if (form.dataset.uiSubmitting === 'true') {
      event.preventDefault();
      return;
    }
    var submitter = event.submitter || form.querySelector('button[type="submit"], button:not([type])');
    if (!submitter || submitter.disabled || submitter.dataset.uiLoading === 'true' || event.defaultPrevented) return;

    form.dataset.uiSubmitting = 'true';
    form.setAttribute('aria-busy', 'true');
    submitter.dataset.uiLoading = 'true';
    submitter.classList.add('is-loading');
    submitter.setAttribute('aria-disabled', 'true');
    submitter.setAttribute('aria-label', '正在提交');
  });
});
