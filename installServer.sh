sudo apt-get update && sudo apt-get install -y python-is-python3 build-essential sqlite3

cd /workspaces/js-eden/servers/search-server/
npm install
cat dumpSQLite.sql | sqlite3 construals.sqlite3
sed "s/SESSION_SECRET: \"\"/SESSION_SECRET: \"$(openssl rand -hex 16)\"/" config-template.js > config.js 
npm run build
cd /workspaces/js-eden/servers/construal-manager/
cp -r /workspaces/js-eden/servers/search-server/lib .
cp -r /workspaces/js-eden/servers/search-server/package*.json .
npm install

cd /workspaces/js-eden/servers/search-server/
npm run start