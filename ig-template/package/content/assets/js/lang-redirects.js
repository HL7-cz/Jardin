// Local override of fhir2.base.template#current (2026-12-09).
// The Publisher supplies available languages on body[data-langs], not a global langs.
// Re-sync or remove this override when the upstream redirect reads that attribute.
(function () {
  'use strict';

  var langs = (document.body.getAttribute('data-langs') || '')
    .split(',').map(function (lang) { return lang.trim(); }).filter(Boolean);
  if (!langs.length) return;

  var userLang = (navigator.language || navigator.userLanguage || '').toLowerCase();
  var lang = langs.find(function (candidate) {
    candidate = candidate.toLowerCase();
    return userLang === candidate || userLang.indexOf(candidate + '-') === 0;
  }) || langs[0];
  var path = window.location.pathname;
  var pageName = path.substring(path.lastIndexOf('/') + 1);
  window.location.replace(lang + '/' + pageName + window.location.search + window.location.hash);
}());
