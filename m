Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872163;
	b=LE8IfE9XwoHtzPFyyJ7u+WCb9o5xJAVW4HYpYFNgsHbSrfKgyf261BG8E+EfLixZeilg
	 5H00JCt1IXyU1XkWFSLeqNpCmxGAZ0sQEGzE4GLQlWY9NFliX0chrF4KqusdWmlFpVEUR
	 WoD5OSthMdKUOpywIIudjPvMAJCDuQeagev/qPTJzowAAb5K2YkJYQC8CgzXqTC0ZzuQe
	 adZW2HxpSEZhAcNtHbfCsEqoPY+Zz3/ddMmWTK9zdog/6ryULKPLZ8ho7ap+oJMwoEXf/
	 de3uP8BOi+cOk3qcssy56JjTdoZoX7r4Vzkcfduux0wa0Fr+ExQf5l55OQ4UAUWpH0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872163;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=avOQP4wZDp/Ov+WQ7fDTx14cENpVjpHRg219DbvJOcM=;
	b=NOlmq0iAtWEByh/UigykW9uVV5a9N+WaWohPfMYx2DYdqSuKCmTEj1JKkMCJvZ/werAK
	 qZrAMw6EUvAzyEoVezTyyRHi/CdK3ipGgCLciUT8IFhOlOmebPaeSS+m127m0hImboeOI
	 Kg1dFBAJocDVFcP3uG4/2vchCQjKTIzpoFMGltDgKK8g38Bts5+ihecyNPzRDWaCxx+4t
	 TUgEnXzVIL672ALy6HC/srlnLXiTyYNFfr3cIKfJO+ZquND+guy2McumBfd7LM4PAn9wK
	 BlaAx1QenrLnUs4ieWG6gLofilOnZ+wtAHBgd6jm4yBdC7tFhanYQVzSvQ3W7qY9vtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=McmAqZsp;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0951E606A31A
	for <dm-devel@lists.linux.dev>; Mon, 21 Dec 2026 16:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0951E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=McmAqZsp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797872162;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=avOQP4wZDp/Ov+WQ7fDTx14cENpVjpHRg219DbvJOcM=;
	b=McmAqZsp1FrrgDAXewmNvwXcyMBd6DyZkAv4QeUUpPFLzJmQnVKbJMcIShwsM9L1Ul/qP5
	aKeTMKis7MFGVV4x5PhG2sABkVsFRMebuh0OIQlC6U2zAS7yWv1pCuJubHAAuj6j2uQ3lP
	I4fDZdNfGLUgKBaIAuuUp+XJq7krtCg=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-517-xaIxhtr_O022AE-MahUbag-1; Mon,
 21 Dec 2026 16:55:57 +0000
X-MC-Unique: xaIxhtr_O022AE-MahUbag-1
X-Mimecast-MFC-AGG-ID: xaIxhtr_O022AE-MahUbag_1797872156
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id EF77918004BB;
	Mon, 21 Dec 2026 16:55:55 +0000 (UTC)
Received: from gandhale-mac.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 27822180197E;
	Mon, 21 Dec 2026 16:55:52 +0000 (UTC)
From: Ganesh Andhale <gandhale@redhat.com>
To: martin.wilck@suse.com
Cc: bmarzins@redhat.com,
	dm-devel@lists.linux.dev,
	mwilck@suse.com
Subject: [PATCH v3 1/3] multipathd: add a flushing reload command
Date: Mon, 21 Dec 2026 22:25:45 +0530
Message-ID: <20261221165547.39982-2-gandhale@redhat.com>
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
X-Mimecast-MFC-PROC-ID: GLFrX0obSuW8U8JMdnWQV4_861gmWpWZnTYG3pR5K8A_1797872156
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Multipath maps keep their existing queue limits on a noflush reload,
even if a user changes a queue limit on an underlying path device.
A resize uses a flushing reload, but there is no command to request
one when the map size stays the same. Users must remove and recreate
the map to pick up the new limits in that case.

Add "reload map <map> flush" to let users refresh queue limits on
an existing map. Reuse the flushing reload path used by resize and
preserve the behavior of plain reload. Refuse a flushing reload if
there are no active paths. Document the risk to queued I/O and add a
CLI parser test.

Signed-off-by: Ganesh Andhale <gandhale@redhat.com>
---
 libmultipath/configure.c   |  1 +
 libmultipath/configure.h   |  2 ++
 libmultipath/print.c       |  2 ++
 multipathd/callbacks.c     |  2 ++
 multipathd/cli.c           |  1 +
 multipathd/cli.h           |  2 ++
 multipathd/cli_handlers.c  | 34 ++++++++++++++++++++++++++--------
 multipathd/fpin_handlers.c |  4 ++--
 multipathd/main.c          | 17 +++++++++--------
 multipathd/main.h          |  3 ++-
 multipathd/multipathd.8.in | 12 ++++++++++++
 tests/cli.c                |  3 +++
 12 files changed, 64 insertions(+), 19 deletions(-)

diff --git a/libmultipath/configure.c b/libmultipath/configure.c
index 9d6aec4d..ad2576f7 100644
--- a/libmultipath/configure.c
+++ b/libmultipath/configure.c
@@ -939,6 +939,7 @@ int domap(struct multipath *mpp, char *params, int is_daemon)
 		r = dm_addmap_reload(mpp, params, 0);
 		break;
 
+	case ACT_RELOAD_FLUSH:
 	case ACT_RESIZE:
 	case ACT_RESIZE_RENAME:
 		if (mpp->ghost_delay_tick > 0 && pathcount(mpp, PATH_UP))
diff --git a/libmultipath/configure.h b/libmultipath/configure.h
index 45ac54fd..01fc9a5b 100644
--- a/libmultipath/configure.h
+++ b/libmultipath/configure.h
@@ -11,6 +11,7 @@
 #define ACT_RENAME_STR          "rename"
 #define ACT_CREATE_STR          "create"
 #define ACT_RESIZE_STR          "resize"
+#define ACT_RELOAD_FLUSH_STR    "reload_flush"
 
 enum actions {
 	ACT_UNDEF,
@@ -26,6 +27,7 @@ enum actions {
 	ACT_IMPOSSIBLE,
 	ACT_RESIZE_RENAME,
 	ACT_SWITCHPG_RENAME,
+	ACT_RELOAD_FLUSH,
 };
 
 /*
diff --git a/libmultipath/print.c b/libmultipath/print.c
index 5d64e01a..6953c6d5 100644
--- a/libmultipath/print.c
+++ b/libmultipath/print.c
@@ -412,6 +412,8 @@ snprint_action (struct strbuf *buff, const struct multipath * mpp)
 		return snprint_str(buff, ACT_RENAME_STR);
 	case ACT_RELOAD:
 		return snprint_str(buff, ACT_RELOAD_STR);
+	case ACT_RELOAD_FLUSH:
+		return snprint_str(buff, ACT_RELOAD_FLUSH_STR);
 	case ACT_CREATE:
 		return snprint_str(buff, ACT_CREATE_STR);
 	case ACT_SWITCHPG:
diff --git a/multipathd/callbacks.c b/multipathd/callbacks.c
index 2027c3a6..0207e246 100644
--- a/multipathd/callbacks.c
+++ b/multipathd/callbacks.c
@@ -48,6 +48,8 @@ void init_handler_callbacks(void)
 	set_handler_callback(VRB_RESUME | Q1_MAP, HANDLER(cli_resume));
 	set_handler_callback(VRB_RESIZE | Q1_MAP, HANDLER(cli_resize));
 	set_handler_callback(VRB_RELOAD | Q1_MAP, HANDLER(cli_reload));
+	set_handler_callback(VRB_RELOAD | Q1_MAP | Q2_FLUSH,
+			     HANDLER(cli_reload_flush));
 	set_handler_callback(VRB_RESET | Q1_MAP, HANDLER(cli_reassign));
 	set_handler_callback(VRB_REINSTATE | Q1_PATH, HANDLER(cli_reinstate));
 	set_handler_callback(VRB_FAIL | Q1_PATH, HANDLER(cli_fail));
diff --git a/multipathd/cli.c b/multipathd/cli.c
index 0d679c86..55757ded 100644
--- a/multipathd/cli.c
+++ b/multipathd/cli.c
@@ -228,6 +228,7 @@ load_keys (void)
 	r += add_key(keys, "setprhold", VRB_SETPRHOLD, 0);
 	r += add_key(keys, "unsetprhold", VRB_UNSETPRHOLD, 0);
 	r += add_key(keys, "pathlist", KEY_PATHLIST, 1);
+	r += add_key(keys, "flush", KEY_FLUSH, 0);
 
 	if (r) {
 		free_keys(keys);
diff --git a/multipathd/cli.h b/multipathd/cli.h
index 3e607389..e5a3e317 100644
--- a/multipathd/cli.h
+++ b/multipathd/cli.h
@@ -63,6 +63,7 @@ enum {
 	KEY_GROUP		= 82,
 	KEY_KEY			= 83,
 	KEY_PATHLIST		= 84,
+	KEY_FLUSH		= 85,
 };
 
 /*
@@ -96,6 +97,7 @@ enum {
 	Q2_GROUP		= KEY_GROUP << 16,
 	Q2_KEY			= KEY_KEY << 16,
 	Q2_PATHLIST		= KEY_PATHLIST << 16,
+	Q2_FLUSH		= KEY_FLUSH << 16,
 
 	/* byte 3: qualifier 3 */
 	Q3_FMT			= KEY_FMT << 24,
diff --git a/multipathd/cli_handlers.c b/multipathd/cli_handlers.c
index f5a13c46..a85943fd 100644
--- a/multipathd/cli_handlers.c
+++ b/multipathd/cli_handlers.c
@@ -800,14 +800,14 @@ cli_del_maps (void *v, struct strbuf *reply, void *data)
 }
 
 static int
-cli_reload(void *v, struct strbuf *reply, void *data)
+do_reload(void *v, struct vectors *vecs, bool flush)
 {
-	struct vectors * vecs = (struct vectors *)data;
-	char * mapname = get_keyparam(v, KEY_MAP);
+	char *mapname = get_keyparam(v, KEY_MAP);
 	struct multipath *mpp;
 
 	mapname = convert_dev(mapname, 0);
-	condlog(2, "%s: reload map (operator)", mapname);
+	condlog(2, "%s: %s map (operator)", mapname,
+		flush ? ACT_RELOAD_FLUSH_STR : ACT_RELOAD_STR);
 	mpp = find_mp_by_str(vecs->mpvec, mapname);
 
 	if (!mpp)
@@ -819,8 +819,26 @@ cli_reload(void *v, struct strbuf *reply, void *data)
 		return 1;
 	}
 
+	if (flush && count_active_paths(mpp) == 0) {
+		condlog(2, "%s: no active paths, refusing %s", mpp->alias,
+			ACT_RELOAD_FLUSH_STR);
+		return 1;
+	}
+
 	mpp->force_udev_reload = 1;
-	return reload_and_sync_map(mpp, vecs);
+	return reload_and_sync_map(mpp, vecs, flush);
+}
+
+static int
+cli_reload(void *v, struct strbuf *reply, void *data)
+{
+	return do_reload(v, data, false);
+}
+
+static int
+cli_reload_flush(void *v, struct strbuf *reply, void *data)
+{
+	return do_reload(v, data, true);
 }
 
 static int
@@ -1503,7 +1521,7 @@ static int cli_set_marginal(void * v, struct strbuf *reply, void * data)
 	}
 	pp->marginal = 1;
 
-	return reload_and_sync_map(pp->mpp, vecs);
+	return reload_and_sync_map(pp->mpp, vecs, false);
 }
 
 static int cli_unset_marginal(void * v, struct strbuf *reply, void * data)
@@ -1530,7 +1548,7 @@ static int cli_unset_marginal(void * v, struct strbuf *reply, void * data)
 	}
 	pp->marginal = 0;
 
-	return reload_and_sync_map(pp->mpp, vecs);
+	return reload_and_sync_map(pp->mpp, vecs, false);
 }
 
 static int cli_unset_all_marginal(void * v, struct strbuf *reply, void * data)
@@ -1561,7 +1579,7 @@ static int cli_unset_all_marginal(void * v, struct strbuf *reply, void * data)
 		vector_foreach_slot (pgp->paths, pp, j)
 			pp->marginal = 0;
 
-	return reload_and_sync_map(mpp, vecs);
+	return reload_and_sync_map(mpp, vecs, false);
 }
 
 #define HANDLER(x) x
diff --git a/multipathd/fpin_handlers.c b/multipathd/fpin_handlers.c
index 92a61bb1..681452e4 100644
--- a/multipathd/fpin_handlers.c
+++ b/multipathd/fpin_handlers.c
@@ -125,7 +125,7 @@ empty:
 	/* walk backwards because reload_and_sync_map() can remove mpp */
 	vector_foreach_slot_backwards(vecs->mpvec, mpp, i) {
 		if (mpp->fpin_must_reload) {
-			ret = reload_and_sync_map(mpp, vecs);
+			ret = reload_and_sync_map(mpp, vecs, false);
 			if (ret == 2)
 				condlog(2, "map removed during reload");
 			else
@@ -426,7 +426,7 @@ static int  fpin_chk_wwn_setpath_marginal(uint16_t host_num,  struct vectors *ve
 	/* walk backwards because reload_and_sync_map() can remove mpp */
 	vector_foreach_slot_backwards(vecs->mpvec, mpp, i) {
 		if (mpp->fpin_must_reload) {
-			ret = reload_and_sync_map(mpp, vecs);
+			ret = reload_and_sync_map(mpp, vecs, false);
 			if (ret == 2)
 				condlog(2, "map removed during reload");
 			else
diff --git a/multipathd/main.c b/multipathd/main.c
index 17b35bf9..324d8191 100644
--- a/multipathd/main.c
+++ b/multipathd/main.c
@@ -1768,7 +1768,7 @@ uev_update_path (struct uevent *uev, struct vectors * vecs)
 			if (mpp->wait_for_udev != UDEV_WAIT_DONE)
 				mpp->wait_for_udev = UDEV_WAIT_RELOAD;
 			else {
-				retval = reload_and_sync_map(mpp, vecs);
+				retval = reload_and_sync_map(mpp, vecs, false);
 				if (retval == 2)
 					condlog(2, "%s: map removed during reload", pp->dev);
 				else
@@ -2362,7 +2362,7 @@ static bool update_prio(struct multipath *mpp, bool refresh_all)
 }
 
 static int reload_map(struct vectors *vecs, struct multipath *mpp,
-		      int is_daemon)
+		      int is_daemon, bool flush)
 {
 	char *params __attribute__((cleanup(cleanup_charp))) = NULL;
 	int r;
@@ -2372,23 +2372,24 @@ static int reload_map(struct vectors *vecs, struct multipath *mpp,
 		condlog(0, "%s: failed to setup map", mpp->alias);
 		return 1;
 	}
-	mpp->action = ACT_RELOAD;
+	mpp->action = flush ? ACT_RELOAD_FLUSH : ACT_RELOAD;
 
 	r = domap(mpp, params, is_daemon);
 	if (r == DOMAP_FAIL || r == DOMAP_RETRY) {
-		condlog(3, "%s: domap (%u) failure "
-			"for reload map", mpp->alias, r);
+		condlog(3, "%s: domap (%u) failure for %s map", mpp->alias, r,
+			flush ? ACT_RELOAD_FLUSH_STR : ACT_RELOAD_STR);
 		return 1;
 	}
 
 	return 0;
 }
 
-int reload_and_sync_map(struct multipath *mpp, struct vectors *vecs)
+int reload_and_sync_map(struct multipath *mpp, struct vectors *vecs,
+			bool flush)
 {
 	int ret = 0;
 
-	if (reload_map(vecs, mpp, 1))
+	if (reload_map(vecs, mpp, 1, flush))
 		ret = 1;
 	if (setup_multipath(vecs, mpp) != 0)
 		return 2;
@@ -3230,7 +3231,7 @@ static void checker_finished(struct vectors *vecs, unsigned int ticks,
 			if (mpp->wait_for_udev != UDEV_WAIT_DONE) {
 				mpp->need_reload = false;
 				mpp->wait_for_udev = UDEV_WAIT_RELOAD;
-			} else if (reload_and_sync_map(mpp, vecs) == 2) {
+			} else if (reload_and_sync_map(mpp, vecs, false) == 2) {
 				/* multipath device deleted */
 				i--;
 				continue;
diff --git a/multipathd/main.h b/multipathd/main.h
index b66208ec..c35dfd47 100644
--- a/multipathd/main.h
+++ b/multipathd/main.h
@@ -45,7 +45,8 @@ void handle_signals(bool);
 int refresh_multipath(struct vectors * vecs, struct multipath * mpp);
 int setup_multipath(struct vectors * vecs, struct multipath * mpp);
 int update_multipath(struct vectors *vecs, char *mapname);
-int reload_and_sync_map(struct multipath *mpp, struct vectors *vecs);
+int reload_and_sync_map(struct multipath *mpp, struct vectors *vecs,
+			bool flush);
 
 bool handle_path_wwid_change(struct path *pp, struct vectors *vecs);
 bool check_path_wwid_change(struct path *pp);
diff --git a/multipathd/multipathd.8.in b/multipathd/multipathd.8.in
index 71228fac..804835b6 100644
--- a/multipathd/multipathd.8.in
+++ b/multipathd/multipathd.8.in
@@ -299,6 +299,18 @@ of its path devices.
 Reload a multipath device.
 .
 .TP
+.B reload map|multipath $map flush
+Reload a multipath device and flush outstanding I/O. This updates the map's
+queue limits to reflect the limits of the underlying path devices.
+.IP
+Multipathd refuses a flushing reload if the map has no active paths.
+All queued I/O that cannot be flushed immediately will fail. Ensure that
+at least one path is healthy before issuing this command, especially when
+.B no_path_retry
+is set to a value other than
+.BR fail .
+.
+.TP
 .B fail path $path
 Sets path $path into failed state.
 .
diff --git a/tests/cli.c b/tests/cli.c
index fbcca095..6a29004f 100644
--- a/tests/cli.c
+++ b/tests/cli.c
@@ -169,6 +169,8 @@ client_2param(show_map_xy_raw_format_h, "show map xy raw form %h",
 client_test(show_map_xy_format_h_raw, "show map xy form %h raw", 0,
 	    VRB_LIST|(KEY_MAP<<8)|(KEY_FMT<<16)|(KEY_RAW<<24), false);
 client_param(list_path_sda, "list path sda", VRB_LIST|Q1_PATH, "sda");
+client_param(reload_map_flush, "reload map mpatha flush",
+	     VRB_RELOAD | Q1_MAP | Q2_FLUSH, "mpatha");
 client_param(add_path_sda, "add path sda", VRB_ADD|Q1_PATH, "sda");
 client_test(list_list_path_sda, "list list path sda", 0,
 	    VRB_LIST|(VRB_LIST<<8)|(KEY_PATH<<16), false);
@@ -219,6 +221,7 @@ static int client_tests(void)
 		cmocka_unit_test(client_2param_show_map_xy_raw_format_h),
 		cmocka_unit_test(client_test_show_map_xy_format_h_raw),
 		cmocka_unit_test(client_param_list_path_sda),
+		cmocka_unit_test(client_param_reload_map_flush),
 		cmocka_unit_test(client_param_add_path_sda),
 		cmocka_unit_test(client_test_list_list_path_sda),
 	};
-- 
2.56.0

