Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424496;
	b=DXTo2Ybsp+7jQ9cUQfN7ZyJziDey40Q1/qqHJbXoKr1GdW2T+upj2u5GsTkkx6tXRNKH
	 8mp/+RM+f+Mw+RnqYeZM3zLd8P1IF1rBXE1jm7D1ilu2fGtw//PIkRYlrY9muggZt/5bY
	 pS7M2tMhVswnYXJNuQcg3z1WbPniEzCYQlvOi1YNqeNZIQAVX03HLtQ8W421j1dTfmq+n
	 SG96pWHt5LZoeiNJKJ+F0jAao7I0o2YOPC5WesHjPIjZWQedV3YxUIxn3/lmJ0iejp55z
	 0O8H/mmIbh/3SFk/M0MWTjxk6a1zIPdCL0bUYN6hARRiJI1HX4Js/pWfyUxX4WAemIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424496;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=oXaW0vYNpk7NVvbuO4vzQlxGpAWXpB+/JC13UR334CQ=;
	b=25XfbKwJOL+LB3K3wbuz7ACqfPcgR1cnUKwT7bQL8kfyQXjjeMF9YuuXa8yEfMGRYJr+
	 43UD1w/l1NQe8Ih4SkXzO+Bfwsdq6PlH7kpvZG1gRFp8O+4SavWBwP7zo5e/VvVYlMoD/
	 hfFC70XuHS9tbttXdvt926hnXWodn/nHzvfH9NX9xMYaLHnBCimvvc02ENrzuDFNL8C3a
	 j+dNchMxUlitIpMB/BMScZAuaVCdb7DicXfF6upb1Zq4uCsROotMDbWIjl6hJ4XaHFAaK
	 20jUyTX9wfAN2FtOIakxsy6yyTqlTGd/NF3jzYYSCUzfXGreRd7DBiUbuOm1LYUWnOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z2mTx7fk;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9641F606A320
	for <dm-devel@lists.linux.dev>; Wed, 16 Dec 2026 12:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9641F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z2mTx7fk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797424494;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oXaW0vYNpk7NVvbuO4vzQlxGpAWXpB+/JC13UR334CQ=;
	b=Z2mTx7fkmCGGVV8jMuQYlGN6GPZ0yQw/inID9Ylf1gxGTF9ZOwwvgdyE0KX0dJSlBkKkTh
	f1vpaZBDrkxk2Lug/LMMDkhqhlJaXmXSQyzULSFVHeH9nHJoco3niGZSQoVr4hwDjEu7Es
	/lxgIDKB5z/hvBSNoB/WXyQR8XDn0do=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-642-0mmFbBZlPu2ZBEygPQXA_Q-1; Wed,
 16 Dec 2026 12:34:49 +0000
X-MC-Unique: 0mmFbBZlPu2ZBEygPQXA_Q-1
X-Mimecast-MFC-AGG-ID: 0mmFbBZlPu2ZBEygPQXA_Q_1797424488
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 22F421956040;
	Wed, 16 Dec 2026 12:34:48 +0000 (UTC)
Received: from gandhale-mac.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 20DF83000707;
	Wed, 16 Dec 2026 12:34:45 +0000 (UTC)
From: Ganesh Andhale <gandhale@redhat.com>
To: christophe.varoqui@opensvc.com
Cc: dm-devel@lists.linux.dev,
	bmarzins@redhat.com,
	mwilck@suse.com
Subject: [PATCH v3 2/3] multipathd: add an interactive help command
Date: Wed, 16 Dec 2026 18:04:36 +0530
Message-ID: <20261216123437.19289-3-gandhale@redhat.com>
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
X-Mimecast-MFC-PROC-ID: 70yJApLI1fCYG1EP1QpN0i30kIO5Y28OVM_8rDpKdSM_1797424488
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Add help so users can list supported commands directly.
Reuse the generated command reference to keep the output in sync with the
registered commands. Allow non-root users to run help without taking the
map state lock.

Document help and test that the parser accepts help and rejects ?.

Suggested-by: Martin Wilck <mwilck@suse.com>
Signed-off-by: Ganesh Andhale <gandhale@redhat.com>
Reviewed-by: Benjamin Marzinski <bmarzins@redhat.com>
---
 multipathd/callbacks.c     |  1 +
 multipathd/cli.c           |  9 ++++++---
 multipathd/cli.h           |  3 ++-
 multipathd/cli_handlers.c  | 11 +++++++++++
 multipathd/multipathd.8.in |  8 ++++++--
 multipathd/uxlsnr.c        |  3 ++-
 tests/cli.c                |  4 ++++
 7 files changed, 32 insertions(+), 7 deletions(-)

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
index 6e8a3b61..2f2ac8e8 100644
--- a/multipathd/cli.c
+++ b/multipathd/cli.c
@@ -176,6 +176,7 @@ load_keys (void)
 
 	r += add_key(keys, "list", VRB_LIST, 0);
 	r += add_key(keys, "show", VRB_LIST, 0);
+	r += add_key(keys, "help", VRB_HELP, 0);
 	r += add_key(keys, "add", VRB_ADD, 0);
 	r += add_key(keys, "remove", VRB_DEL, 0);
 	r += add_key(keys, "del", VRB_DEL, 0);
@@ -445,11 +446,13 @@ do_genhelp(struct strbuf *reply, const char *cmd, int error) {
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
index fc623960..b7e77e0e 100644
--- a/multipathd/cli_handlers.c
+++ b/multipathd/cli_handlers.c
@@ -33,6 +33,17 @@
 #include "cli_handlers.h"
 #include <ctype.h>
 
+static int cli_help(void *v, struct strbuf *reply, void *data)
+{
+	condlog(3, "help (operator)");
+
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
index 70346460..5d885b6f 100644
--- a/multipathd/multipathd.8.in
+++ b/multipathd/multipathd.8.in
@@ -113,8 +113,8 @@ abstract namespace socket and the \fI@PATHNAME_SOCKET@\fR socket file.
 libmpathcmd will use either of these sockets to connect to multipathd. The
 socket file can be useful to communicate with multipathd from different
 namespaces since it can be bind mounted in them, unlike the abstract namespace
-socket. Multipathd will accept \fBlist|show\fR commands from any user. All
-other commands must be issued by root.
+socket. Multipathd accepts \fBlist|show\fR and \fBhelp\fR commands from
+any user. All other commands must be issued by root.
 .PP
 It is possible to change the sockets that multipathd listens on. If
 \fImultipathd.socket\fR is running, multipathd will use the sockets it listens
@@ -137,6 +137,10 @@ was set for the daemon using \fImultipathd.socket\fR or the
 The following commands can be used in interactive mode:
 .
 .TP
+.B help
+Show the list of supported interactive commands.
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
index 033f487c..8e80d3a1 100644
--- a/tests/cli.c
+++ b/tests/cli.c
@@ -115,6 +115,8 @@ client_test(empty, "", ENOMEM, 0, false);
 client_test(bogus, "bogus", ESRCH, 0, false);
 client_test(list, "list", 0, VRB_LIST, false);
 client_test(show, "show", 0, VRB_LIST, false);
+client_test(help, "help", 0, VRB_HELP, true);
+client_test(question_mark, "?", ESRCH, 0, false);
 client_test(s, "s", ESRCH, 0, false);
 /* partial match works if it's unique */
 client_test(sh, "sh", ESRCH, 0, false);
@@ -183,6 +185,8 @@ static int client_tests(void)
 		cmocka_unit_test(client_test_bogus),
 		cmocka_unit_test(client_test_list),
 		cmocka_unit_test(client_test_show),
+		cmocka_unit_test(client_test_help),
+		cmocka_unit_test(client_test_question_mark),
 		cmocka_unit_test(client_test_s),
 		cmocka_unit_test(client_test_sh),
 		cmocka_unit_test(client_test_sho),
-- 
2.56.0

