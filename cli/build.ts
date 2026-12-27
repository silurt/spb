import { IMainProcessOptions } from '@puresamari/spb-core';
import { execSync } from 'child_process';
import { Command } from 'commander';
import path from 'path';
import rimraf from 'rimraf';

import { build, createBuilder, getProgressBar, printBuilder } from './utils';

export function make(program: Command) {
  const heat = new Command('build');

  heat
    .action(async () => {

      const builder = createBuilder(program.opts() as IMainProcessOptions);
      const config = builder.options;

      if (config.clearOutputFolder !== false) {
        rimraf.sync(path.join(config.output, '*'));
      }

      printBuilder(builder);

      await build(builder, getProgressBar(builder));

      if (config.postBuild) {
        await execSync(config.postBuild);
      }

    });
  return heat;
}