Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268435;
	b=LrwTq3aes5J5wSSuRcilw72RhAZvjyn4C4KDGOCl7taFCIbZojXNLiTM8tIXdWyFRRtF
	 xAtrZeMWZW66l/khrin+GVHSTbq0Xjsx3xUzt1yljU3lzAH4qWHCrbLd5rbi1mw4XlMYy
	 te1dS8ocSBbeajQMOF7LrniOqBfmCmmTxue9jndx8ISWpmhZJOxtIe/K/tGz3hp7YtI4T
	 KkIHeWYOWrCSXFb40bszwm1jPaDufgqwe4l1eV1OX5Dx16akxTtmq+mja+7LXF9FrpAs+
	 gTBy0yP4Cyxea5fYxP3TpPwIR+1W6nii2R5Xwsx++YJM780mUWCzgFumFKFcc5Fs+WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268435;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=GiQpvHo5q27tujHExtC+4u4HOysWvrhS0KH208duEEs=;
	b=4VjGyImWn83iLj2pmYiR/bN2e5TlSPHKwXl049ihhbmS6tY0mIkhKyKlsMyKTneEpIoJ
	 WJ7vl5wfeDiyKdIu5/kSH5a02cWrWp5FGE+tyuvSPgVhJQtIIwvtoiVsERpCV8btrMsbN
	 FhaQsWOibtdRA4e+V6Z4WupQ+g9K4I7+UcJ0fY0VQdEp7boo0XkkMxcPjahcxHhA/8unH
	 vZMtLUhlSN78i0EL1xrlxKmY0Ra85xkgv0VJXuOBYxb6nAxdXITRjiUDS89OoNfaq8IGQ
	 ykTRTX56BHpTBPYA85PC7M9ETAXb0BTLALZxE7Cwzw7nf/LmIZitUoH8CHuGWMAloTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ki0ol4Xx;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE4F606A31D
	for <dm-devel@lists.linux.dev>; Mon, 14 Dec 2026 17:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAE4F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ki0ol4Xx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797268433;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GiQpvHo5q27tujHExtC+4u4HOysWvrhS0KH208duEEs=;
	b=Ki0ol4Xx1zclGgms4U6ZRKiT73R5B1jSEbP9JQqq1Y8IUSUqLdPE3d5kZ1wfPUiwBCQNuR
	X39h1uxPoObQNUga/QhOfq62Q5drUyEDvRmp8XkaAZdB8Vy4z1ucKQaTnd9YCI5Tol9zyM
	umqqTuQEbsDFGr8T7u6/O16iMPW0xtQ=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-513--jB3HdxWPJC7gViqC2PZAw-1; Mon,
 14 Dec 2026 17:13:50 +0000
X-MC-Unique: -jB3HdxWPJC7gViqC2PZAw-1
X-Mimecast-MFC-AGG-ID: -jB3HdxWPJC7gViqC2PZAw_1797268429
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 26EE519560B4;
	Mon, 14 Dec 2026 17:13:49 +0000 (UTC)
Received: from gandhale-mac.redhat.com (unknown [10.67.32.15])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 61F131800BFB;
	Mon, 14 Dec 2026 17:13:45 +0000 (UTC)
From: Ganesh Andhale <gandhale@redhat.com>
To: christophe.varoqui@opensvc.com
Cc: dm-devel@lists.linux.dev,
	bmarzins@redhat.com,
	mwilck@suse.com
Subject: [PATCH v2 2/2] multipathd: add an interactive show version command
Date: Mon, 14 Dec 2026 22:43:39 +0530
Message-ID: <20261214171340.75333-2-gandhale@redhat.com>
In-Reply-To: <20261214171340.75333-1-gandhale@redhat.com>
References: <20261214171340.75333-1-gandhale@redhat.com>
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
X-Mimecast-MFC-PROC-ID: aFEDNvmySZlHyOMNmGhpuZOe7jTzxlTUA3xaJKoUpZo_1797268429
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
 multipathd/cli_handlers.c  | 36 ++++++++++++++++++++++++++++++++++++
 multipathd/multipathd.8.in |  7 +++++++
 tests/cli.c                |  8 ++++++++
 6 files changed, 56 insertions(+)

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
index 445231a0..03a0722b 100644
--- a/multipathd/cli.c
+++ b/multipathd/cli.c
@@ -203,6 +203,7 @@ load_keys (void)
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
index fa08332d..4b61e6bc 100644
--- a/multipathd/cli_handlers.c
+++ b/multipathd/cli_handlers.c
@@ -42,6 +42,42 @@ static int cli_help(void *v, struct strbuf *reply, void *data)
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
index d69c56b6..12d06881 100644
--- a/multipathd/multipathd.8.in
+++ b/multipathd/multipathd.8.in
@@ -236,6 +236,13 @@ paths, and whether multipathd is currently handling a uevent.
 Show the current state of the multipathd daemon.
 .
 .TP
+.B list|show version
+Show the versions of multipath-tools, libdevmapper, kernel device-mapper, and
+the kernel dm-multipath target. Unavailable versions are shown as
+.BR unknown .
+This command is available to non-root users.
+.
+.TP
 .B reset maps|multipaths stats
 Reset the statistics of all multipath devices.
 .
diff --git a/tests/cli.c b/tests/cli.c
index b43fdfaa..d7655e28 100644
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

