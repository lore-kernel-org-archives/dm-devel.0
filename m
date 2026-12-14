Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268432;
	b=rTY1hUTpDX8z/f2imSwVunQDUaP7RlgUQrpAfy1XcQJFJ8oHMS+qlKvTo3olPgAQGB/6
	 3+0xOxDD+mGjU7Hlrs3sbFYwqCfEqSG3qoKr/i2cOtHdRy3WPCo0IPmFkhIekf13H4xCZ
	 xsif0YxTf82GBpRV4syrGeASSx338iF2QbHYe2iJ5eFJ27E/CunRjKCE8JXF/ieAzaIf2
	 Bz0BOM5h4RpyqQzCemXA0hlixhyRWq79Oo+YhM7m4cIyqAxqVTECtRHftRns6SE2sAH4G
	 krjYxOBJ8GsBguu7UWscZjNTktdgFu2R/bcQSz38nd2GINOgAsXETv6IU3L82KFg4+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268432;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=KNptUR04jMvkqftZcT30Qybxrp3e6VYTbwqVvysg0fA=;
	b=tph148UP6g2AxbW3x2covuh56qv1F0l5qbCh3qqZt4xF/pLeBtLUw/XNa2MRkkqjLttj
	 xZGRe2vSIeXM8oibN4b1HH3+b9MIWMsPrLlpMapL04aGV/hAHyuQgvlHg8DYn0nNS5Vhk
	 rH2+VOUcyWeuNUE0z/F1TIEGT7+olhPR5AU0Wx43++ZzMxvqMXgfjowCbvOxpf60rGmkm
	 WL0aodWuv+uydhZ218m+rwp4ySiFRRTMH7LpaHFPqkZPhSKPBODYN3dgsCOsExBgVQJEF
	 iYk7UMkyILJfRs3SusIL+GJq+t9bJevI0L6crzjK4APgbpXQS1JokbtpF15fYXLcuXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WsInKMVN;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E38EB606A327
	for <dm-devel@lists.linux.dev>; Mon, 14 Dec 2026 17:13:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E38EB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WsInKMVN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797268430;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=KNptUR04jMvkqftZcT30Qybxrp3e6VYTbwqVvysg0fA=;
	b=WsInKMVNj+L9infXmVCPrJe5+rEQOsnn188Vhx5yjyewStlTPZxqiJRlENU/eZx4/urm+d
	5TrivFc6vaK3gzQyWtSIl/u6T1ST/JsjAWJBgDcnFRDUwxY/Q284wXoJ5PMxA27QfTvHGv
	3iA/WOHBFJoRMNTUdThghDF9k4bJwEI=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-453-DtQgnIPOPzqfj0WH58O8GA-1; Mon,
 14 Dec 2026 17:13:46 +0000
X-MC-Unique: DtQgnIPOPzqfj0WH58O8GA-1
X-Mimecast-MFC-AGG-ID: DtQgnIPOPzqfj0WH58O8GA_1797268425
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 893941800349;
	Mon, 14 Dec 2026 17:13:45 +0000 (UTC)
Received: from gandhale-mac.redhat.com (unknown [10.67.32.15])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id DBD361800BFA;
	Mon, 14 Dec 2026 17:13:42 +0000 (UTC)
From: Ganesh Andhale <gandhale@redhat.com>
To: christophe.varoqui@opensvc.com
Cc: dm-devel@lists.linux.dev,
	bmarzins@redhat.com,
	mwilck@suse.com
Subject: [PATCH v2 1/2] multipathd: add an interactive help command
Date: Mon, 14 Dec 2026 22:43:38 +0530
Message-ID: <20261214171340.75333-1-gandhale@redhat.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: sHrenq4y8byNX7EZivRM2ENztSdbSmOemiP81nu4UhA_1797268425
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Add help and its ? alias so users can list supported commands directly.
Reuse the generated command reference to keep the output in sync with the
registered commands. Allow non-root users to run help without taking the
map state lock.

Document the command and cover both spellings in the parser tests.

Suggested-by: Martin Wilck <mwilck@suse.com>
Signed-off-by: Ganesh Andhale <gandhale@redhat.com>
Reviewed-by: Benjamin Marzinski <bmarzins@redhat.com>
---
 multipathd/callbacks.c     |  1 +
 multipathd/cli.c           | 10 +++++++---
 multipathd/cli.h           |  3 ++-
 multipathd/cli_handlers.c  |  9 +++++++++
 multipathd/multipathd.8.in |  5 +++++
 multipathd/uxlsnr.c        |  3 ++-
 tests/cli.c                |  4 ++++
 7 files changed, 30 insertions(+), 5 deletions(-)

diff --git a/multipathd/callbacks.c b/multipathd/callbacks.c
index 8637506b..6ff1b764 100644
--- a/multipathd/callbacks.c
+++ b/multipathd/callbacks.c
@@ -1,5 +1,6 @@
 void init_handler_callbacks(void)
 {
+	set_unlocked_handler_callback(VRB_HELP, HANDLER(cli_help));
 	set_handler_callback(VRB_LIST | Q1_PATHS, HANDLER(cli_list_paths));
 	set_handler_callback(VRB_LIST | Q1_PATHS | Q2_FMT, HANDLER(cli_list_paths_fmt));
 	set_handler_callback(VRB_LIST | Q1_PATHS | Q2_RAW | Q3_FMT,
diff --git a/multipathd/cli.c b/multipathd/cli.c
index 6e8a3b61..445231a0 100644
--- a/multipathd/cli.c
+++ b/multipathd/cli.c
@@ -176,6 +176,8 @@ load_keys (void)
 
 	r += add_key(keys, "list", VRB_LIST, 0);
 	r += add_key(keys, "show", VRB_LIST, 0);
+	r += add_key(keys, "help", VRB_HELP, 0);
+	r += add_key(keys, "?", VRB_HELP, 0);
 	r += add_key(keys, "add", VRB_ADD, 0);
 	r += add_key(keys, "remove", VRB_DEL, 0);
 	r += add_key(keys, "del", VRB_DEL, 0);
@@ -445,11 +447,13 @@ do_genhelp(struct strbuf *reply, const char *cmd, int error) {
 	return get_strbuf_len(reply) - initial_len;
 }
 
-
-void genhelp_handler(const char *cmd, int error, struct strbuf *reply)
+int genhelp_handler(const char *cmd, int error, struct strbuf *reply)
 {
-	if (do_genhelp(reply, cmd, error) == -1)
+	if (do_genhelp(reply, cmd, error) == -1) {
 		condlog(0, "genhelp_handler: out of memory");
+		return 1;
+	}
+	return 0;
 }
 
 char *
diff --git a/multipathd/cli.h b/multipathd/cli.h
index 8de7d5b4..e903d638 100644
--- a/multipathd/cli.h
+++ b/multipathd/cli.h
@@ -41,6 +41,7 @@ enum {
 	VRB_GETPRHOLD		= 26,
 	VRB_SETPRHOLD		= 27,
 	VRB_UNSETPRHOLD		= 28,
+	VRB_HELP		= 29,
 
 	/* Qualifiers, values must be different from verbs */
 	KEY_PATH		= 65,
@@ -150,7 +151,7 @@ int set_handler_callback__ (uint32_t fp, cli_handler *fn, bool locked);
 
 int get_cmdvec (char *cmd, vector *v, bool allow_incomplete);
 struct handler *find_handler_for_cmdvec(const struct vector_s *v);
-void genhelp_handler (const char *cmd, int error, struct strbuf *reply);
+int genhelp_handler (const char *cmd, int error, struct strbuf *reply);
 
 int load_keys (void);
 char * get_keyparam (vector v, uint8_t code);
diff --git a/multipathd/cli_handlers.c b/multipathd/cli_handlers.c
index fc623960..fa08332d 100644
--- a/multipathd/cli_handlers.c
+++ b/multipathd/cli_handlers.c
@@ -33,6 +33,15 @@
 #include "cli_handlers.h"
 #include <ctype.h>
 
+static int cli_help(void *v, struct strbuf *reply, void *data)
+{
+	if (genhelp_handler("help", 0, reply)) {
+		truncate_strbuf(reply, 0);
+		return 1;
+	}
+	return 0;
+}
+
 static struct path *
 find_path_by_str(const struct vector_s *pathvec, const char *str,
 		  const char *action_str)
diff --git a/multipathd/multipathd.8.in b/multipathd/multipathd.8.in
index b1d39963..d69c56b6 100644
--- a/multipathd/multipathd.8.in
+++ b/multipathd/multipathd.8.in
@@ -137,6 +137,11 @@ was set for the daemon using \fImultipathd.socket\fR or the
 The following commands can be used in interactive mode:
 .
 .TP
+.B help|?
+Show the list of supported interactive commands. This command is available to
+non-root users.
+.
+.TP
 .B list|show paths
 Show the paths that multipathd is monitoring, and their state.
 .
diff --git a/multipathd/uxlsnr.c b/multipathd/uxlsnr.c
index b8207306..d9af3c9f 100644
--- a/multipathd/uxlsnr.c
+++ b/multipathd/uxlsnr.c
@@ -523,7 +523,8 @@ static int client_state_machine(struct client *c, struct vectors *vecs,
 			/* Permission check */
 			struct key *kw = VECTOR_SLOT(c->cmdvec, 0);
 
-			if (!c->is_root && kw->code != VRB_LIST) {
+			if (!c->is_root && kw->code != VRB_LIST &&
+			    kw->code != VRB_HELP) {
 				c->error = -EPERM;
 				condlog(0, "%s: cli[%d]: unauthorized cmd \"%s\"",
 					__func__, c->fd, c->cmd);
diff --git a/tests/cli.c b/tests/cli.c
index 033f487c..b43fdfaa 100644
--- a/tests/cli.c
+++ b/tests/cli.c
@@ -115,6 +115,8 @@ client_test(empty, "", ENOMEM, 0, false);
 client_test(bogus, "bogus", ESRCH, 0, false);
 client_test(list, "list", 0, VRB_LIST, false);
 client_test(show, "show", 0, VRB_LIST, false);
+client_test(help, "help", 0, VRB_HELP, true);
+client_test(help_alias, "?", 0, VRB_HELP, true);
 client_test(s, "s", ESRCH, 0, false);
 /* partial match works if it's unique */
 client_test(sh, "sh", ESRCH, 0, false);
@@ -183,6 +185,8 @@ static int client_tests(void)
 		cmocka_unit_test(client_test_bogus),
 		cmocka_unit_test(client_test_list),
 		cmocka_unit_test(client_test_show),
+		cmocka_unit_test(client_test_help),
+		cmocka_unit_test(client_test_help_alias),
 		cmocka_unit_test(client_test_s),
 		cmocka_unit_test(client_test_sh),
 		cmocka_unit_test(client_test_sho),
-- 
2.56.0

