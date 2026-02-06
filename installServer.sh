sudo apt-get update && sudo apt-get install -y python-is-python3 build-essential sqlite3

cd /workspaces/js-eden/servers/search-server/
npm install
cat dumpSQLite.sql | sqlite3 construals.sqlite3
sed "s/SESSION_SECRET: \"\"/SESSION_SECRET: \"$(openssl rand -hex 16)\"/" config-template.js > config.js 
npm run build
npm run start