import { createRequire } from 'node:module';

const require = createRequire('C:/Program Files/WindowsApps/OpenAI.CodexPrimaryRuntime.v26-1119-907-0_26.1119.907.0_x64__3k8sg7r9htsxt/dependencies/node/node_modules/@oai/artifact-tool/package.json');
const { FileBlob, PresentationFile } = require('@oai/artifact-tool');

const source = 'C:/Users/David/Downloads/CareLoop_Team49_Graduation_Project (1).pptx';
const presentation = await PresentationFile.importPptx(await FileBlob.load(source));
const inspect = await presentation.inspect({ kind: 'slide,textbox,table', maxChars: 300000 });
console.log(inspect.ndjson);
