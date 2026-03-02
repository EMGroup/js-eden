sudo apt-get update && sudo apt-get install -y python-is-python3 build-essential sqlite3

cd /workspaces/js-eden/servers/search-server/
npm install
if [ ! -f "construals.sqlite3" ]
then
    cat dumpSQLite.sql | sqlite3 construals.sqlite3
    sed "s/SESSION_SECRET: \"\"/SESSION_SECRET: \"$(openssl rand -hex 16)\"/" config-template.js > config.js 
fi

cd /workspaces/js-eden/
echo "Modifying database.js to use a local database within the container (if this is not what you want, you should modify js/core/database.js)"
git apply -p0 --reject <<'EOF'
--- js/core/database.js	2026-03-02 18:06:47.187374821 +0000
+++ js/core/database.js	2026-03-02 18:01:25.166695677 +0000
@@ -14,13 +14,13 @@
 	userid: undefined,
 	// Note: reverse order, last is popped off to try first
 	repositories: [
-		document.location.protocol+"//jseden.dcs.warwick.ac.uk/construalmanager",
+		// document.location.protocol+"//jseden.dcs.warwick.ac.uk/construalmanager",
 		"http://localhost:18882"
 	],
 	repoindex: 0,
 	retrycount: 0,
 	connected: false,
-	searchServer: document.location.protocol+"//jseden.dcs.warwick.ac.uk",
+	searchServer: 	"http://localhost:18882",
 	querycache: null,
 	qcacheloaded: false,
 	qcachetimeout: undefined
EOF
npm run release
cd /workspaces/js-eden/servers/search-server/

npm run build
npm run start