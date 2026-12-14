local baseTemplate = {
  host: 'dev.local',
  url: 'https://' + self.host,
};

local composedConfig = baseTemplate + {
  host: 'prod.example',
};

{
  devUrl: baseTemplate.url,         // "https://dev.local"
  prodUrl: composedConfig.url,      // "https://prod.example"
}
