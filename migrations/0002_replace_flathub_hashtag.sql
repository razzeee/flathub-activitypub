UPDATE posts
SET data = json_set(
  data,
  '$.contentHtml',
  substr(
    json_extract(data, '$.contentHtml'),
    1,
    length(json_extract(data, '$.contentHtml')) - length('#Flathub ' || footer)
  ) || '#FlathubApps ' || footer
)
FROM (
  SELECT 'release' AS post_kind, '#LinuxApps</p>' AS footer
  UNION ALL
  SELECT 'new-app', '#LinuxApps #NewOnFlathub</p>'
)
WHERE kind = post_kind
  AND substr(json_extract(data, '$.contentHtml'), -length(char(10) || '<p>#Flathub ' || footer))
    = char(10) || '<p>#Flathub ' || footer;
