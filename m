Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424499;
	b=t0z+mEOAgpSdtbie1PnfhaXZ1iPpi4X1JUSu2wxUSV8lRWRX6TK6mNpUWzduN4bgkHM/
	 5y02Dw7IjUeS1BthA4TH7mrkw3uQfBtuFPpc3bqEK2mUsx9qehz+XTxQLV9OyeNfbxrXf
	 kJdivSiw8yOqKKjsR97zfY2N5SBkhPj9wSPEAYzgK+KQ3pANE0IOTYHkPRB2FSR27NVN8
	 EC01xZpsUl4EinUmawrphiMnf3ka/ZImUak4BGQtdt8DdGB2Np4ymu7DP5P+xXGdKdexQ
	 MiBbNH+wAf6XJZwcMsXNdZRB+LZaK6yiCe/FmzV2fTlJhZhhfPnyQqJoobaHahO4fjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424499;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=EmeTNOcSNgoZCxuq1mipZOOrcwEjU2h8IlOPWFQotQU=;
	b=3E/LjHqF6C2hW/GhQMCnsLAGRisxNJSOux2G5hjiQm3qwd9FWIiYLoLGWSS9gxSq+yHn
	 vGSzk6qjP2z51iJNnT0ZJ2xsjtEJBdHzjInGwHF0Cm69eN6MTOl5nIOxXZkAVDNSr5s7i
	 V3nUh6IQLkzn6WEgKHbiCeCW/x/GWk7qyqO4csPlUjm1idkn34/OLGl2bnefsY7wrNY8Q
	 ZgoJ419VaCLbjIeN5UNGXLxW7fsmMalyovBSq4XiF1XfQnGM3Gw0w7tHMSv9RMXERd7cU
	 WN1m5+gdEVpOMX+IsfmANMHp4aKa0hO032QtQVSJ1pqzIIywL7t0eddSR5OC4JP0a6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DF+fDX80;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5B2E606A326
	for <dm-devel@lists.linux.dev>; Wed, 16 Dec 2026 12:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5B2E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DF+fDX80
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797424497;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EmeTNOcSNgoZCxuq1mipZOOrcwEjU2h8IlOPWFQotQU=;
	b=DF+fDX80RoqkKv3ggLzd4vvrlwFZU4nxF/z4lNUE6BZiaSBQX6pEcQ10/K72uQGtxxhXkr
	MZWRUaq3NHwoLCgYINob046WYC9rSTZNoIffm/NSLoIg7Z/4FK/+ialKxloo6q9YXzTG9V
	rXURIf0Rw1AnEIIANqi7/5v5Lk2HKVA=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-656-wY-g8K2bOwOrnedTOg8lCA-1; Wed,
 16 Dec 2026 12:34:51 +0000
X-MC-Unique: wY-g8K2bOwOrnedTOg8lCA-1
X-Mimecast-MFC-AGG-ID: wY-g8K2bOwOrnedTOg8lCA_1797424490
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id C2DB118004E0;
	Wed, 16 Dec 2026 12:34:50 +0000 (UTC)
Received: from gandhale-mac.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id BEC813000709;
	Wed, 16 Dec 2026 12:34:48 +0000 (UTC)
From: Ganesh Andhale <gandhale@redhat.com>
To: christophe.varoqui@opensvc.com
Cc: dm-devel@lists.linux.dev,
	bmarzins@redhat.com,
	mwilck@suse.com
Subject: [PATCH v3 3/3] multipathd: add an interactive show version command
Date: Wed, 16 Dec 2026 18:04:37 +0530
Message-ID: <20261216123437.19289-4-gandhale@redhat.com>
In-Reply-To: <20261216123437.19289-1-gandhale@redhat.com>
References: <20261216123437.19289-1-gandhale@redhat.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 2ypnLFGpntFdd-mfVfGL4RolLFrENaZZeWxQA2WaMOU_1797424490
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Collect the multipath-tools, libdevmapper, kernel device-mapper, and
dm-multipath target versions in one reply for troubleshooting. Reuse
libmp_get_version() and print unknown for any unavailable component.

Register the command without the map state lock. Both show version and
list version are available to non-root users. Document the command and
test both spellings and their supported abbreviations.

Suggested-by: Martin Wilck <mwilck@suse.com>
Signed-off-by: Ganesh Andhale <gandhale@redhat.com>
---
 multipathd/callbacks.c     |  2 ++
 multipathd/cli.c           |  1 +
 multipathd/cli.h           |  2 ++
 multipathd/cli_handlers.c  | 38 ++++++++++++++++++++++++++++++++++++++
 multipathd/multipathd.8.in |  6 ++++++
 tests/cli.c                |  8 ++++++++
 6 files changed, 57 insertions(+)

diff --git a/multipathd/callbacks.c b/multipathd/callbacks.c
index 6ff1b764..d0c2a761 100644
--- a/multipathd/callbacks.c
+++ b/multipathd/callbacks.c
@@ -9,6 +9,8 @@ void init_handler_callbacks(void)
 	set_handler_callback(VRB_LIST | Q1_MAPS, HANDLER(cli_list_maps));
 	set_handler_callback(VRB_LIST | Q1_STATUS, HANDLER(cli_list_status));
 	set_unlocked_handler_callback(VRB_LIST | Q1_DAEMON, HANDLER(cli_list_daemon));
+	set_unlocked_handler_callback(VRB_LIST | Q1_VERSION,
+				      HANDLER(cli_list_version));
 	set_handler_callback(VRB_LIST | Q1_MAPS | Q2_STATUS,
 			     HANDLER(cli_list_maps_status));
 	set_handler_callback(VRB_LIST | Q1_MAPS | Q2_STATS,
diff --git a/multipathd/cli.c b/multipathd/cli.c
index 2f2ac8e8..e7808aab 100644
--- a/multipathd/cli.c
+++ b/multipathd/cli.c
@@ -202,6 +202,7 @@ load_keys (void)
 	r += add_key(keys, "group", KEY_GROUP, 1);
 	r += add_key(keys, "reconfigure", VRB_RECONFIGURE, 0);
 	r += add_key(keys, "daemon", KEY_DAEMON, 0);
+	r += add_key(keys, "version", KEY_VERSION, 0);
 	r += add_key(keys, "status", KEY_STATUS, 0);
 	r += add_key(keys, "stats", KEY_STATS, 0);
 	r += add_key(keys, "topology", KEY_TOPOLOGY, 0);
diff --git a/multipathd/cli.h b/multipathd/cli.h
index e903d638..60ee74e2 100644
--- a/multipathd/cli.h
+++ b/multipathd/cli.h
@@ -65,6 +65,7 @@ enum {
 	KEY_KEY			= 83,
 	KEY_PATHLIST		= 84,
 	KEY_FLUSH_IO		= 85,
+	KEY_VERSION		= 86,
 };
 
 /*
@@ -86,6 +87,7 @@ enum {
 	Q1_ALL			= KEY_ALL << 8,
 	Q1_DAEMON		= KEY_DAEMON << 8,
 	Q1_STATUS		= KEY_STATUS << 8,
+	Q1_VERSION		= KEY_VERSION << 8,
 
 	/* byte 2: qualifier 2 */
 	Q2_FMT			= KEY_FMT << 16,
diff --git a/multipathd/cli_handlers.c b/multipathd/cli_handlers.c
index b7e77e0e..8ef97b28 100644
--- a/multipathd/cli_handlers.c
+++ b/multipathd/cli_handlers.c
@@ -44,6 +44,44 @@ static int cli_help(void *v, struct strbuf *reply, void *data)
 	return 0;
 }
 
+static int cli_list_version(void *v, struct strbuf *reply, void *data)
+{
+	static const struct {
+		int source;
+		const char *name;
+	} components[] = {
+		{ MULTIPATH_VERSION, "multipath-tools" },
+		{ DM_LIBRARY_VERSION, "libdevmapper" },
+		{ DM_KERNEL_VERSION, "kernel device-mapper" },
+		{ DM_MPATH_TARGET_VERSION, "kernel dm-multipath target" },
+	};
+	unsigned int version[3];
+
+	condlog(3, "list version (operator)");
+
+	for (size_t i = 0; i < ARRAY_SIZE(components); i++) {
+		int ret;
+
+		if (libmp_get_version(components[i].source, version))
+			ret = print_strbuf(reply, "%s: unknown\n",
+					   components[i].name);
+		else if (components[i].source == DM_LIBRARY_VERSION)
+			ret = print_strbuf(reply, "%s: %u.%.2u.%.2u\n",
+					   components[i].name, version[0],
+					   version[1], version[2]);
+		else
+			ret = print_strbuf(reply, "%s: %u.%u.%u\n",
+					   components[i].name, version[0],
+					   version[1], version[2]);
+		if (ret < 0) {
+			truncate_strbuf(reply, 0);
+			return 1;
+		}
+	}
+
+	return 0;
+}
+
 static struct path *
 find_path_by_str(const struct vector_s *pathvec, const char *str,
 		  const char *action_str)
diff --git a/multipathd/multipathd.8.in b/multipathd/multipathd.8.in
index 5d885b6f..349857c4 100644
--- a/multipathd/multipathd.8.in
+++ b/multipathd/multipathd.8.in
@@ -235,6 +235,12 @@ paths, and whether multipathd is currently handling a uevent.
 Show the current state of the multipathd daemon.
 .
 .TP
+.B list|show version
+Show the versions of multipath-tools, libdevmapper, kernel device-mapper, and
+the kernel dm-multipath target. Unavailable versions are shown as
+.BR unknown .
+.
+.TP
 .B reset maps|multipaths stats
 Reset the statistics of all multipath devices.
 .
diff --git a/tests/cli.c b/tests/cli.c
index 8e80d3a1..e02c1fde 100644
--- a/tests/cli.c
+++ b/tests/cli.c
@@ -121,6 +121,10 @@ client_test(s, "s", ESRCH, 0, false);
 /* partial match works if it's unique */
 client_test(sh, "sh", ESRCH, 0, false);
 client_test(sho, "sho", 0, VRB_LIST, false);
+client_test(show_version, "show version", 0, VRB_LIST | Q1_VERSION, true);
+client_test(list_version, "list version", 0, VRB_LIST | Q1_VERSION, true);
+client_test(show_ver, "show ver", 0, VRB_LIST | Q1_VERSION, true);
+client_test(sho_version, "sho version", 0, VRB_LIST | Q1_VERSION, true);
 client_test(add, "add", 0, VRB_ADD, false);
 client_test(resume, "resume", 0, VRB_RESUME, false);
 client_test(disablequeueing, "disablequeueing", 0, VRB_DISABLEQ, false);
@@ -190,6 +194,10 @@ static int client_tests(void)
 		cmocka_unit_test(client_test_s),
 		cmocka_unit_test(client_test_sh),
 		cmocka_unit_test(client_test_sho),
+		cmocka_unit_test(client_test_show_version),
+		cmocka_unit_test(client_test_list_version),
+		cmocka_unit_test(client_test_show_ver),
+		cmocka_unit_test(client_test_sho_version),
 		cmocka_unit_test(client_test_add),
 		cmocka_unit_test(client_test_resume),
 		cmocka_unit_test(client_test_disablequeueing),
-- 
2.56.0

