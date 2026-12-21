Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872167;
	b=GmGheTjvPndq76b2NT7pBfxgBvbjyhGEggQEIBj94IDG96Zal2ffuJ7cBIcH0lNBD9Bh
	 OXZm/xYjazxXM5nrI4MlG/HYwOiUXvrRAdK+V1j95tjRdlo1/DFxajtXfN5xxGifTziVJ
	 GN7CrPnpJsMFwfFD4jv9WOczYCN8vPWnMYjd5o3x5l+8pXFrO7HcGo6AjDN/u/S+hmvWg
	 BXNpgelzvd5nECbB3WkL1fmyX70uvdJz2Sg4liDCs+OWsX+PSLjX5n14afiznLNsI7LC0
	 Bov6CsLfTehy9BKaHXmFio5HeZDZ8x8t5SjY0rYW4Lzl5onentpUvskqVO5QqibF7oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872167;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=ybmsVNgIGVRgH+jJRM0pVl5WszadVEkmNb5Qa1qOQ9o=;
	b=ygI9FE8UXCNNTYyGNwwLox9hAx6LGh8ltdVWcRiqu9AvXqYPedjFAP3PK/r2PzOKWeAo
	 xE2zuFEabK6+SdY8JVr+uY9cg3KHCzuttR/cYOseg4aszNSSntK6wwvZYB5jyE+CHjHm6
	 g2vKQAGmsc/iEQdxYbWVhSFj17Xgr1R/fo24rQ4BOrI0TwgDIA8prHKEpbWtviYD9mbrk
	 mmCFysdNwjIdrNwLmDu9qcHSIHAyUs4eJiUn9jJuD7MUzW8nk4zC1Fx7rBXxm+F6YyCzW
	 5UTv9JFG9tJ6ZB6uHCHl+xy4x/y0jsW2eAb+SjHEIOcuYj5GatsmfmFPB5P2zsunIOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iMEaVABL;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1AB606A330
	for <dm-devel@lists.linux.dev>; Mon, 21 Dec 2026 16:56:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E1AB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iMEaVABL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797872165;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ybmsVNgIGVRgH+jJRM0pVl5WszadVEkmNb5Qa1qOQ9o=;
	b=iMEaVABLDAy5GzAP/0GGaMR4/W/3WySypeSbBRsmOUG9MaPYxBiJYoJoouQHPxOtRSRYDn
	+PqUaoZWHhrJARH1F1A0MAaGKS5zU41vIJ/dww4lELwGYmIvmF1ASilCsF5WyxEDsdOIIA
	spVHkaf47IQqocqGo/tu4WodGR7PS+o=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-663-6aHKKMRlOc-0R9upFlY8wA-1; Mon,
 21 Dec 2026 16:56:02 +0000
X-MC-Unique: 6aHKKMRlOc-0R9upFlY8wA-1
X-Mimecast-MFC-AGG-ID: 6aHKKMRlOc-0R9upFlY8wA_1797872162
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id C1C081956057;
	Mon, 21 Dec 2026 16:56:01 +0000 (UTC)
Received: from gandhale-mac.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 892031800BFC;
	Mon, 21 Dec 2026 16:55:59 +0000 (UTC)
From: Ganesh Andhale <gandhale@redhat.com>
To: martin.wilck@suse.com
Cc: bmarzins@redhat.com,
	dm-devel@lists.linux.dev,
	mwilck@suse.com
Subject: [PATCH v3 3/3] multipathd: add an interactive show version command
Date: Mon, 21 Dec 2026 22:25:47 +0530
Message-ID: <20261221165547.39982-4-gandhale@redhat.com>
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
X-Mimecast-MFC-PROC-ID: hIMRW2UGH_6UDoqSJaAQ2MjZg5ZotEv5Xd1qYNsLDr4_1797872162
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
index 5ebf9d87..e664800d 100644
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
index 5918daba..cbb60f1f 100644
--- a/multipathd/cli.c
+++ b/multipathd/cli.c
@@ -201,6 +201,7 @@ load_keys (void)
 	r += add_key(keys, "group", KEY_GROUP, 1);
 	r += add_key(keys, "reconfigure", VRB_RECONFIGURE, 0);
 	r += add_key(keys, "daemon", KEY_DAEMON, 0);
+	r += add_key(keys, "version", KEY_VERSION, 0);
 	r += add_key(keys, "status", KEY_STATUS, 0);
 	r += add_key(keys, "stats", KEY_STATS, 0);
 	r += add_key(keys, "topology", KEY_TOPOLOGY, 0);
diff --git a/multipathd/cli.h b/multipathd/cli.h
index f1bb5851..4a9c4e67 100644
--- a/multipathd/cli.h
+++ b/multipathd/cli.h
@@ -65,6 +65,7 @@ enum {
 	KEY_KEY			= 83,
 	KEY_PATHLIST		= 84,
 	KEY_FLUSH		= 85,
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
index 85f454e8..2ce702de 100644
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
index e9324e8c..13cb3b41 100644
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
index ad38a1d1..86dea6a0 100644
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

