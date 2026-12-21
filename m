Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872164;
	b=PcuW6gecEiilTxwx1U7EEAaqPF2vyIUNl41HGzlpLCn+X1QQLJIZ1DO9c8cB4YtzK694
	 SLbSJ3F4PhjNrgmQ4tV9ebiAmvhtGlEjWe7tDWnzd/MD1m+bzFNcB1CpDQ9rsZig92f9F
	 35ZyAHkHyCxT1RBMZBueCT3U23m0roa2LMI0PxO/PKcp37JK4mlJsgBebcfsnIg+sb2kt
	 zJ0tbj7BXk3LIZwhORWFS5NoNteYMpaSQCDPNxmWXYXhRg4Et2Y424z6jdr4uJjTZbh7r
	 WWZjQXygyfkDdfoYihxWzIrZn4MKH/G7ryPG02+B1q/hY1hCr7zIvhzw7NGSJzN7RCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872164;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=3swWwFe87O/jH1yU6Yy0vdc2Oaf1/u/HQwRK/fT1Lik=;
	b=4ibbi+pJQFuunz4Tvb4q4lSfWFMdqP2q3xP1z5RGnzCF0e92yMIe9/4YeDBA5DHL1H68
	 /Y07HkeE+49BppmL2wPNuxS5Nzla+sblsu3ek4wd6vMMP1bLMTIi1rKBub2dcST10jFNE
	 RBN2X1HO45tTOypGpUR5cfoakPQl8VgZTzOQeOW2tRee4eTcX64CiOtaAv56PmFJJkj9v
	 dhp0Bq4hTMdVBHfumCecG5BIKWEqaRWSzIsl7XvtWDAthETyh0V7hiq9zE4dZG7/ZrOKZ
	 QhLI0uVAZzOpyKB8zD03lwc2dcncD2ObOH6B64IjoGcHCWJ6MOxgTy4qIkTXWOmwexw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KAZmIPEm;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A519E606A330
	for <dm-devel@lists.linux.dev>; Mon, 21 Dec 2026 16:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A519E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KAZmIPEm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797872162;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3swWwFe87O/jH1yU6Yy0vdc2Oaf1/u/HQwRK/fT1Lik=;
	b=KAZmIPEmyaHxIvQND6nFFy5basAiF3nw3zDNQo1VfEvHT94EmdLUXL9uo5C71k1zkhWIrU
	wfttHJ7tizoaH0Q6nsKQd6ktVtD27mmDDCa9yCQVZD21RB39jpr6GzgifUj8s4HUMcCkLV
	4DmMI11LimKuuEupkmGoOzQGji4+5z8=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-388-ckLBxF3LMpy1czeJE3Lazw-1; Mon,
 21 Dec 2026 16:56:00 +0000
X-MC-Unique: ckLBxF3LMpy1czeJE3Lazw-1
X-Mimecast-MFC-AGG-ID: ckLBxF3LMpy1czeJE3Lazw_1797872159
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DEA131956041;
	Mon, 21 Dec 2026 16:55:58 +0000 (UTC)
Received: from gandhale-mac.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id B7204180197E;
	Mon, 21 Dec 2026 16:55:56 +0000 (UTC)
From: Ganesh Andhale <gandhale@redhat.com>
To: martin.wilck@suse.com
Cc: bmarzins@redhat.com,
	dm-devel@lists.linux.dev,
	mwilck@suse.com
Subject: [PATCH v3 2/3] multipathd: add an interactive help command
Date: Mon, 21 Dec 2026 22:25:46 +0530
Message-ID: <20261221165547.39982-3-gandhale@redhat.com>
In-Reply-To: <20261221165547.39982-1-gandhale@redhat.com>
References: <20261221165547.39982-1-gandhale@redhat.com>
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
X-Mimecast-MFC-PROC-ID: mJW8T06T4TavrnhfHHQfEGvFVK7JJFRyQW6s131bjAU_1797872159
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
index 0207e246..5ebf9d87 100644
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
index 55757ded..5918daba 100644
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
index e5a3e317..f1bb5851 100644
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
index a85943fd..85f454e8 100644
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
index 804835b6..e9324e8c 100644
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
index 6a29004f..ad38a1d1 100644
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

