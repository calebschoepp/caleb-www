const autoprefixer = require("autoprefixer");

// Hugo restricts Node to the project directory. Older Browserslist versions
// search parent directories for a lockfile when reporting outdated data.
if (process.permission) {
  process.env.BROWSERSLIST_IGNORE_OLD_DATA = "1";
}

// We use global browser targets, so skip the search for local usage stats.
module.exports = (options) => autoprefixer({ stats: {}, ...options });
