Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424490;
	b=vnxMgk3sg13j8UVE+HW1iz7i0942JIVfghdd/Z9VE3eDjzY+WOQn47nIvT0K4USr++EI
	 JOsZrvXVpF2d2Y+X9w5Q/iF77EHR+6cL4LxkeZHNmj2ElTzhmJeYxRhSEbt704DG8oDlR
	 3N3B7Ai/n2WsWq2wA5tLs26jF6sQ1LgVF1Uv897Us7g3wxX1wpyqEJdslBEDDKmPABhuB
	 Uono7qPrVUpLAnPnRGEMhVSHQQu2qqoL67qUIdBANx/GIqz3BncrNhEN15sRi6kVRJFT0
	 hEgOs3ZO+QkfngRIB+0HN810lzwKu23jU2v08gYIXNCYfSIGcBwDZh8FihmVmoB9Eag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424490;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=dD2r68+YECH13jFN5i3THRefk0QmoE6nBx2cx0ZyIBI=;
	b=GKLAROkQ//3/rn1eqFmeThjF9FJAd59VGZXCwxyRX4To8Uv85Ju1L6ljOAbVYpT6HbvO
	 FfxyoO5iHfO7+4Ms0fpJuNKIgTuJ3ZoIJriJfpLybmNGZR3WVqTyiWOanVZ9c3Ab2WLBj
	 +JSv2gnVqyqplK8KwRYKDcFWMSjhni0/KtGS1ZbTydd8B+Ipm8XBFRUHURMFtKD7nNDAl
	 4u7ctEfHWjw+iWoNGPVf9U7PYcIpkPNnVM3EtNu0daxcNAY3xyN0lif19Rwaqg64HssxD
	 cCzJy7UrxuYO0YlhtWHUY3LeQ9KWKku44KUR8nXnBLoMS13ZtpFnuB1wU2Xqgu1CaAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Jt7iCdL8;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB3B606A31D
	for <dm-devel@lists.linux.dev>; Wed, 16 Dec 2026 12:34:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FB3B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Jt7iCdL8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797424488;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dD2r68+YECH13jFN5i3THRefk0QmoE6nBx2cx0ZyIBI=;
	b=Jt7iCdL8dVf1/ugQ0ncnUxLwyc6z/mCuT8Dq+cl9Xk89Va3AnUR9QI6Fpv3nqXnoQ1LX2V
	VC/4T3HQnbvSJ70KajAsg1XL2+xkmOwgQxcBANMvcbdDuutuZC/Goas7LhXa0kZc6Fvh7G
	5FRYaOVIzlZdQFxQhAPORjP4+IVLAmE=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-15-UKCDH3p1P2eP5wDlEjfbIA-1; Wed,
 16 Dec 2026 12:34:46 +0000
X-MC-Unique: UKCDH3p1P2eP5wDlEjfbIA-1
X-Mimecast-MFC-AGG-ID: UKCDH3p1P2eP5wDlEjfbIA_1797424485
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 7B7471800473;
	Wed, 16 Dec 2026 12:34:45 +0000 (UTC)
Received: from gandhale-mac.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id ADD263000709;
	Wed, 16 Dec 2026 12:34:42 +0000 (UTC)
From: Ganesh Andhale <gandhale@redhat.com>
To: christophe.varoqui@opensvc.com
Cc: dm-devel@lists.linux.dev,
	bmarzins@redhat.com,
	mwilck@suse.com
Subject: [PATCH v3 1/3] multipathd: add a flushing reload command
Date: Wed, 16 Dec 2026 18:04:35 +0530
Message-ID: <20261216123437.19289-2-gandhale@redhat.com>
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
X-Mimecast-MFC-PROC-ID: F6pjraMLL2Wc0rAdD8gIyaZgSOrt30KEAMAUttmtNRg_1797424485
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Multipath maps keep their existing queue limits on a noflush reload,
even if a user changes a queue limit on an underlying path device.
A resize uses a flushing reload, but there is no command to request
one when the map size stays the same. Users must remove and recreate
the map to pick up the new limits in that case.

Add "reload map <map> flushio" to let users refresh queue limits on
an existing map. Reuse the flushing reload path used by resize and
preserve the behavior of plain reload. Document the risk of failing
queued I/O and add a CLI parser test.

Signed-off-by: Ganesh Andhale <gandhale@redhat.com>
---
 libmultipath/configure.c   |  1 +
 libmultipath/configure.h   |  2 ++
 libmultipath/print.c       |  2 ++
 multipathd/callbacks.c     |  2 ++
 multipathd/cli.c           |  1 +
 multipathd/cli.h           |  2 ++
 multipathd/cli_handlers.c  | 28 ++++++++++++++++++++--------
 multipathd/fpin_handlers.c |  4 ++--
 multipathd/main.c          | 18 ++++++++++--------
 multipathd/main.h          |  3 ++-
 multipathd/multipathd.8.in | 13 ++++++++++++-
 tests/cli.c                |  3 +++
 12 files changed, 59 insertions(+), 20 deletions(-)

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
index 2027c3a6..8637506b 100644
--- a/multipathd/callbacks.c
+++ b/multipathd/callbacks.c
@@ -48,6 +48,8 @@ void init_handler_callbacks(void)
 	set_handler_callback(VRB_RESUME | Q1_MAP, HANDLER(cli_resume));
 	set_handler_callback(VRB_RESIZE | Q1_MAP, HANDLER(cli_resize));
 	set_handler_callback(VRB_RELOAD | Q1_MAP, HANDLER(cli_reload));
+	set_handler_callback(VRB_RELOAD | Q1_MAP | Q2_FLUSH_IO,
+			     HANDLER(cli_reload_flush));
 	set_handler_callback(VRB_RESET | Q1_MAP, HANDLER(cli_reassign));
 	set_handler_callback(VRB_REINSTATE | Q1_PATH, HANDLER(cli_reinstate));
 	set_handler_callback(VRB_FAIL | Q1_PATH, HANDLER(cli_fail));
diff --git a/multipathd/cli.c b/multipathd/cli.c
index 0d679c86..6e8a3b61 100644
--- a/multipathd/cli.c
+++ b/multipathd/cli.c
@@ -188,6 +188,7 @@ load_keys (void)
 	r += add_key(keys, "resize", VRB_RESIZE, 0);
 	r += add_key(keys, "reset", VRB_RESET, 0);
 	r += add_key(keys, "reload", VRB_RELOAD, 0);
+	r += add_key(keys, "flushio", KEY_FLUSH_IO, 0);
 	r += add_key(keys, "forcequeueing", VRB_FORCEQ, 0);
 	r += add_key(keys, "disablequeueing", VRB_DISABLEQ, 0);
 	r += add_key(keys, "restorequeueing", VRB_RESTOREQ, 0);
diff --git a/multipathd/cli.h b/multipathd/cli.h
index 3e607389..8de7d5b4 100644
--- a/multipathd/cli.h
+++ b/multipathd/cli.h
@@ -63,6 +63,7 @@ enum {
 	KEY_GROUP		= 82,
 	KEY_KEY			= 83,
 	KEY_PATHLIST		= 84,
+	KEY_FLUSH_IO		= 85,
 };
 
 /*
@@ -96,6 +97,7 @@ enum {
 	Q2_GROUP		= KEY_GROUP << 16,
 	Q2_KEY			= KEY_KEY << 16,
 	Q2_PATHLIST		= KEY_PATHLIST << 16,
+	Q2_FLUSH_IO		= KEY_FLUSH_IO << 16,
 
 	/* byte 3: qualifier 3 */
 	Q3_FMT			= KEY_FMT << 24,
diff --git a/multipathd/cli_handlers.c b/multipathd/cli_handlers.c
index f5a13c46..fc623960 100644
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
+	condlog(2, "%s: reload map%s (operator)", mapname,
+		flush ? " with flush" : "");
 	mpp = find_mp_by_str(vecs->mpvec, mapname);
 
 	if (!mpp)
@@ -820,7 +820,19 @@ cli_reload(void *v, struct strbuf *reply, void *data)
 	}
 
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
@@ -1503,7 +1515,7 @@ static int cli_set_marginal(void * v, struct strbuf *reply, void * data)
 	}
 	pp->marginal = 1;
 
-	return reload_and_sync_map(pp->mpp, vecs);
+	return reload_and_sync_map(pp->mpp, vecs, false);
 }
 
 static int cli_unset_marginal(void * v, struct strbuf *reply, void * data)
@@ -1530,7 +1542,7 @@ static int cli_unset_marginal(void * v, struct strbuf *reply, void * data)
 	}
 	pp->marginal = 0;
 
-	return reload_and_sync_map(pp->mpp, vecs);
+	return reload_and_sync_map(pp->mpp, vecs, false);
 }
 
 static int cli_unset_all_marginal(void * v, struct strbuf *reply, void * data)
@@ -1561,7 +1573,7 @@ static int cli_unset_all_marginal(void * v, struct strbuf *reply, void * data)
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
index 17b35bf9..24577de7 100644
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
@@ -2372,23 +2372,25 @@ static int reload_map(struct vectors *vecs, struct multipath *mpp,
 		condlog(0, "%s: failed to setup map", mpp->alias);
 		return 1;
 	}
-	mpp->action = ACT_RELOAD;
+	mpp->action = flush ? ACT_RELOAD_FLUSH : ACT_RELOAD;
 
 	r = domap(mpp, params, is_daemon);
 	if (r == DOMAP_FAIL || r == DOMAP_RETRY) {
-		condlog(3, "%s: domap (%u) failure "
-			"for reload map", mpp->alias, r);
+		condlog(3, "%s: domap (%u) failure for %s map",
+			mpp->alias, r,
+			flush ? "reload-flush" : "reload");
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
@@ -3230,7 +3232,7 @@ static void checker_finished(struct vectors *vecs, unsigned int ticks,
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
index 71228fac..70346460 100644
--- a/multipathd/multipathd.8.in
+++ b/multipathd/multipathd.8.in
@@ -296,7 +296,18 @@ of its path devices.
 .
 .TP
 .B reload map|multipath $map
-Reload a multipath device.
+Reload a multipath device. A regular reload leaves the map's queue limits
+unchanged when the underlying path devices' queue limits change.
+.
+.TP
+.B reload map|multipath $map flushio
+Reload a multipath device and flush outstanding I/O so the map refreshes
+its queue limits from the underlying paths.
+.IP
+.B Note:
+I/O cannot remain queued during a flushing reload. If the map is configured
+to queue I/O when no usable paths are available, the reload can cause that
+I/O to fail.
 .
 .TP
 .B fail path $path
diff --git a/tests/cli.c b/tests/cli.c
index fbcca095..033f487c 100644
--- a/tests/cli.c
+++ b/tests/cli.c
@@ -169,6 +169,8 @@ client_2param(show_map_xy_raw_format_h, "show map xy raw form %h",
 client_test(show_map_xy_format_h_raw, "show map xy form %h raw", 0,
 	    VRB_LIST|(KEY_MAP<<8)|(KEY_FMT<<16)|(KEY_RAW<<24), false);
 client_param(list_path_sda, "list path sda", VRB_LIST|Q1_PATH, "sda");
+client_param(reload_map_flushio, "reload map mpatha flushio",
+	     VRB_RELOAD|Q1_MAP|Q2_FLUSH_IO, "mpatha");
 client_param(add_path_sda, "add path sda", VRB_ADD|Q1_PATH, "sda");
 client_test(list_list_path_sda, "list list path sda", 0,
 	    VRB_LIST|(VRB_LIST<<8)|(KEY_PATH<<16), false);
@@ -220,6 +222,7 @@ static int client_tests(void)
 		cmocka_unit_test(client_test_show_map_xy_format_h_raw),
 		cmocka_unit_test(client_param_list_path_sda),
 		cmocka_unit_test(client_param_add_path_sda),
+		cmocka_unit_test(client_param_reload_map_flushio),
 		cmocka_unit_test(client_test_list_list_path_sda),
 	};
 
-- 
2.56.0

