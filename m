Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537003;
	b=wkacrY+sX/ndpb85SAyCAhtr+Rxxv1H6E9egQQPD4dc+gVZ6yP9UTgIJn0PIe54Edj88
	 wr5GarqPXKCedKbRHXagTspUVq+BYVNKV/MtKBzsXGpnCzTLBsI7sMAAvkU7ZqkqdCOx3
	 /MidqDWIXkk8absdYu8Mz8dik4ehQWsKe7MevmMP4N8TnHK2/alpZ56ndH1EpyWHF6EqD
	 mH3mf8pOHtczWBfx2qDs8YrdM4IKCIEkGpTVS2cDukaDKvNhNrDK5BVNOlSa1voVCAApD
	 XbKFK86TyIpMI1Uqqc/gb9OIqnUpxSEbaIXA80kouqQfr+sYJbrKW4uldnfUJryJmWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UmQ51fhGgcyjp2pbYW8EclsuCKwOAXIfVN5I/i12XpM=;
	b=UgKwYNu7RtBNmUjtykHNmOO7IsyRGTjHcOoliUaqm1PAZwX5k4ZXBIj/1/EjKIfGq3Ta
	 I+qi2HrU0zeshKawqPeyGNtyzs9qjX9jZozXRBtKFLhyusSNgY5lxEBuYkea2IOHWYEqs
	 tKxKA/LD4ptUyqfTPPxGWaDznoi1Hk2vFe7ZI2UiY57gcLq6IVefA1XJd0fghjQkZBoEO
	 GcTAvCc8mKCKvWNmGAmXjloS+xuqJ3eec23Ca7yEjSSjZQbJbt3EJju2VXTkzjctya8nq
	 NxH/cIcKkQLPWMs3s/OQpq4x4YeFDClDA8DnEef9QDSaYPkCY3gOjRxroVoHH8NmukQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=FXlLoJMb;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B27A606A32C
	for <dm-devel@lists.linux.dev>; Thu, 17 Dec 2026 19:50:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B27A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=FXlLoJMb
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a3a7cb097so1897202eec.0
        for <dm-devel@lists.linux.dev>; Thu, 17 Dec 2026 11:50:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797537002; x=1798141802; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UmQ51fhGgcyjp2pbYW8EclsuCKwOAXIfVN5I/i12XpM=;
        b=FXlLoJMbDQsyxJCoqyMlR4Vbxa0oHK6OZgYd5uaWiLg3NrrEsrbbThkGvJCY36DxsA
         rf/dlzzpYkJysvrRv48xgvyFibnqwsbRqmN2cDXMuxzVcpyAAViXOGmRwM/fIhsKG75Z
         lWqKk+CKLPGhw8llxHbq1FsUswwnuSdm2GhJ+XpE64OOyPSECvyuuZie5eOPTOxmHRGy
         TNQb2d7QJqY5znpQODJN5QwHjqxtOTzPWpa5d83eLYZK4hAzqSjbMO5mqlzNxek5btBI
         90Vgr7I4Ous97GMmg823lBe0sqpu70H6XqOuMVkHNrKqZnBLiEC07ijO9MDTqeZIgZiX
         /ExA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537002; x=1798141802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UmQ51fhGgcyjp2pbYW8EclsuCKwOAXIfVN5I/i12XpM=;
        b=LO5B4dJJ/CgmW94POSpuYeV90i3wdOtrCyoSAYQHCr8LiqffPNiWrFfErEdgZYNrhR
         6Cp0UpsPJBtcYTqpWtgx4eiYm4wgA6iabzQubp/pOwriaogkwYxMcdLphcDVTHMNyVgB
         pdmqDQxECl84cYJ6peFCAB+PmevtYWv0lwFyf/NF5zqEMmA8LLfrzzvMNzHRJKyibQOY
         0nnuxK2LntA0wIF/pz+Q52BDvU97MQ4dHOeyB4+7WpvkWuq4MQ5qNq78vYl3ABlcP8AD
         9uWmZsZXpw9kV6FVF+97q+kS1BJHS3YONg838Bd/4A2/i0pePKKS2vJ4YtaC8aalAqIG
         0/ZA==
X-Gm-Message-State: AB4q+uE92OX0fE8WZgg0F+BbczTzOLy4DNjMLuMmdRI1+DrJ1aQ0dHAf
	8vysI9PC4yY2DXKLl3I9fKuOmJxPBv+BDWbzR0ncLGIwnqdtBg/rsry1fMHaj5W8fLpYkrMEMjY
	mA2IT4mxE2Q9Vr0on965cM/lOfiwKAxoePlakGkQVZz5gb2vsJ8hNpIMqn8H1CU/DQTjEA7ywA6
	TFQBprE5lnnwl79rLGEWu3KcQYOAfl0hef9gfeN1fecM57pP4=
X-Gm-Gg: AZFdTZd2zd1JLHkfdwoZMihotCwBCC20jwJoXDeunDTv8Fwu85ThNq78w1g5J3nNn6w
	nL9AcNqgfei7tu4qPC6gXlbEBO2dUTMmPM4Ki9kfU0G9WP6qguS3cF7mdanZMFCF6WuaR5l9tde
	7ub8yooe+UuMB8getWPlQJ4seuptt7E94VcC0SPorwO/VwSlrnQqEt0cgI4+x0/fuvQaWzb4I/K
	tgVj4bmWk46go+M9LruD7IV4V+42uK4UalpcwAknprbnvj6XFufziQoTC+3s37BeoFhWmPQRElT
	ZT7Hvzo31MRf1pqhIZfrN4jdx3W5VU8SUdIZe32zhqgOWp+7ioiDnfq79YXlBNIhPZgXGrAq6Dl
	kGTK9o0mZzlaGHKEN5IXmBxc9gc3Os0KYqHQsXd+eSgBiPaYRYKAAZHiGVU+O2H5aOuPpShM5PP
	wKOEfi5tOGpDcPCx4c4GZnopNnBWoFSdZrwb/n/yRiejUcJB5hMrAuNU0gEQW/6h1mSecCSZ8Oc
	6p5xwNyeFd4VG/db7WnhYLMT6l5wgq0bp2ovdC15y6OhH61mzf7PRMEeDuKsWMpON/9xlfenP5M
	ydI9sBSAFGbmnn8ifos0viyCQCP2O0NyWJjIQ0gSg97ewfvf9DQF5LXWgCzssZItjyeNorbt0Rw
	tobCc4O8krRyPB/ylQG+UalwFIEfCC6OZFZrCOxj5PXvuxqSq8X2f9kosvshWo/UZfIc69AcYAV
	E7hMjwIlIlwb3PfYfAQio2AKCffpDKtmsTAr7ZviEC
X-Received: by 2002:a05:7300:3b03:b0:38a:7abd:3c72 with SMTP id 5a478bee46e88-38a7abd3dd3mr1735201eec.13.1797537001547;
        Thu, 17 Dec 2026 11:50:01 -0800 (PST)
Received: from brian--MacBookPro18.purestorage.com ([170.85.201.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm16289834eec.19.2026.12.17.11.50.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 11:50:01 -0800 (PST)
From: Brian Bunker <brian@purestorage.com>
To: dm-devel@lists.linux.dev
Cc: Benjamin Marzinski <bmarzins@redhat.com>,
	Martin Wilck <mwilck@suse.com>,
	Christophe Varoqui <christophe.varoqui@opensvc.com>
Subject: [PATCH v8 1/1] multipathd: recheck WWIDs of re-added paths with the device
Date: Thu, 17 Dec 2026 11:49:52 -0800
Message-ID: <20261217194952.61909-2-brian@purestorage.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261217194952.61909-1-brian@purestorage.com>
References: <20261217194952.61909-1-brian@purestorage.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

multipathd takes a path's WWID from udev. When a change uevent reports
a different WWID, uev_update_path() removes the path from its map and
re-adds it through uev_add_path(), which places it in whatever map owns
the new WWID. The removal can block for seconds while the map is
suspended, so by the time the path is re-added, the WWID in the uevent
may no longer be what the device reports. If it is wrong, the path goes
into the map of a different LUN and I/O for one LUN is silently sent to
another.

If recheck_wwid is set, confirm the WWID with the device over SG_IO
before such a re-add puts the path into a map, as recheck_wwid already
does when a failed path comes back. If the device doesn't confirm it,
or its WWID can't be read, leave the path out of the map: orphan it,
clear its WWID and mark it INIT_MISSING_UDEV, so the checker retriggers
udev after retrigger_delay and the path is re-added from fresh data.
Do the same if the path state is still pending: the kernel treats a
new path as usable, and waiting for the state or for SG_IO would stall
the uevent handler. A path that is down is checked by recheck_wwid once
it comes up.

To tell these re-adds from ordinary adds, turn the need_do_map argument
of uev_add_path() and ev_add_path() into a set of enum add_path_flags:
ADD_PATH_LOAD_MAP, as before, and the new ADD_PATH_CHECK_WWID. The
latter is passed only for the re-add at the end of uev_update_path()
after udev reported a changed WWID. The re-add after a udev retrigger,
and ordinary adds, are unchanged, so udev data obtained by a retrigger
is trusted.

Split check_path_wwid() out of check_path_wwid_change() so that a
failure to read the device's WWID can be told apart from a match.
check_path_wwid_change() still returns true only on a mismatch.

Document the new case under recheck_wwid in multipath.conf(5).

Signed-off-by: Brian Bunker <brian@purestorage.com>
---
 multipath/multipath.conf.5.in |  9 ++--
 multipathd/cli_handlers.c     |  2 +-
 multipathd/main.c             | 77 +++++++++++++++++++++++++++--------
 multipathd/main.h             | 13 +++++-
 4 files changed, 79 insertions(+), 22 deletions(-)

diff --git a/multipath/multipath.conf.5.in b/multipath/multipath.conf.5.in
index a577dfc8..c3568e75 100644
--- a/multipath/multipath.conf.5.in
+++ b/multipath/multipath.conf.5.in
@@ -1382,9 +1382,12 @@ The default is: \fB\(dqNONE\(dq\fR
 If set to \fIyes\fR, when a failed path is restored, its wwid is rechecked. If
 the wwid has changed, the path is removed from the current multipath device,
 and re-added as a new path. Multipathd will also recheck a path's wwid if it is
-manually re-added. This option only works for SCSI devices that are configured
-to use the default uid_attribute, \fIID_SERIAL\fR, or sysfs for getting their
-wwid.
+manually re-added, and before re-adding a path whose wwid udev reported as
+changed. If the device doesn't confirm the new wwid, its wwid can't be read, or
+the path's state isn't known yet, the path is left out of the multipath device
+and udev is asked to report its wwid again. This option only works for SCSI
+devices that are configured to use the default uid_attribute, \fIID_SERIAL\fR,
+or sysfs for getting their wwid.
 .RS
 .TP
 The default is: \fBno\fR
diff --git a/multipathd/cli_handlers.c b/multipathd/cli_handlers.c
index f5a13c46..4b28917f 100644
--- a/multipathd/cli_handlers.c
+++ b/multipathd/cli_handlers.c
@@ -673,7 +673,7 @@ cli_add_path (void *v, struct strbuf *reply, void *data)
 			return 1;
 		}
 	}
-	return ev_add_path(pp, vecs, 1);
+	return ev_add_path(pp, vecs, ADD_PATH_LOAD_MAP);
 blacklisted:
 	append_strbuf_str(reply, "blacklisted\n");
 	condlog(2, "%s: path blacklisted", param);
diff --git a/multipathd/main.c b/multipathd/main.c
index 9bce4d6b..c438132e 100644
--- a/multipathd/main.c
+++ b/multipathd/main.c
@@ -1086,15 +1086,25 @@ handle_path_wwid_change(struct path *pp, struct vectors *vecs)
 	return removed;
 }
 
-bool
-check_path_wwid_change(struct path *pp)
+enum wwid_check_result {
+	WWID_CHECK_MATCH,
+	WWID_CHECK_MISMATCH,
+	WWID_CHECK_FAILED,
+};
+
+/*
+ * Compare pp->wwid with the WWID that the device reports over SG_IO.
+ * WWID_CHECK_FAILED means that the device's WWID couldn't be read, so
+ * nothing is known about whether it matches.
+ */
+static enum wwid_check_result check_path_wwid(struct path *pp)
 {
 	char wwid[WWID_SIZE];
 	int len = 0;
 	size_t i;
 
 	if (!strlen(pp->wwid))
-		return false;
+		return WWID_CHECK_MATCH;
 
 	/* Get the real fresh device wwid by sgio. sysfs still has old
 	 * data, so only get_vpd_sgio will work to get the new wwid */
@@ -1103,7 +1113,7 @@ check_path_wwid_change(struct path *pp)
 	if (len <= 0) {
 		condlog(2, "%s: failed to check wwid by sgio: len = %d",
 			pp->dev, len);
-		return false;
+		return WWID_CHECK_FAILED;
 	}
 
 	/*Strip any trailing blanks */
@@ -1115,10 +1125,15 @@ check_path_wwid_change(struct path *pp)
 	if (strncmp(wwid, pp->wwid, WWID_SIZE)) {
 		condlog(0, "%s: wwid '%s' doesn't match wwid '%s' from device",
 			pp->dev, pp->wwid, wwid);
-		return true;
+		return WWID_CHECK_MISMATCH;
 	}
 
-	return false;
+	return WWID_CHECK_MATCH;
+}
+
+bool check_path_wwid_change(struct path *pp)
+{
+	return check_path_wwid(pp) == WWID_CHECK_MISMATCH;
 }
 
 /*
@@ -1127,8 +1142,7 @@ check_path_wwid_change(struct path *pp)
  */
 static int uev_update_path (struct uevent *uev, struct vectors * vecs);
 
-static int
-uev_add_path (struct uevent *uev, struct vectors * vecs, int need_do_map)
+static int uev_add_path(struct uevent *uev, struct vectors *vecs, unsigned int flags)
 {
 	struct path *pp;
 	int ret = 0, i;
@@ -1180,7 +1194,7 @@ uev_add_path (struct uevent *uev, struct vectors * vecs, int need_do_map)
 				     DI_ALL | DI_BLACKLIST);
 			pthread_cleanup_pop(1);
 			if (r == PATHINFO_OK && !prev_mpp)
-				ret = ev_add_path(pp, vecs, need_do_map);
+				ret = ev_add_path(pp, vecs, flags);
 			else if (r == PATHINFO_OK &&
 				 !strncmp(pp->wwid, prev_mpp->wwid, WWID_SIZE)) {
 				/*
@@ -1255,7 +1269,7 @@ uev_add_path (struct uevent *uev, struct vectors * vecs, int need_do_map)
 		conf = get_multipath_config();
 		pp->checkint = conf->checkint;
 		put_multipath_config(conf);
-		ret = ev_add_path(pp, vecs, need_do_map);
+		ret = ev_add_path(pp, vecs, flags);
 	} else {
 		condlog(0, "%s: failed to store path info, "
 			"dropping event",
@@ -1297,8 +1311,7 @@ sysfs_get_ro (struct path *pp)
  * 0: added
  * 1: error
  */
-int
-ev_add_path (struct path * pp, struct vectors * vecs, int need_do_map)
+int ev_add_path(struct path *pp, struct vectors *vecs, unsigned int flags)
 {
 	struct multipath * mpp;
 	char *params __attribute__((cleanup(cleanup_charp))) = NULL;
@@ -1315,6 +1328,34 @@ ev_add_path (struct path * pp, struct vectors * vecs, int need_do_map)
 		condlog(0, "%s: failed to get path uid", pp->dev);
 		goto fail; /* leave path added to pathvec */
 	}
+	/*
+	 * The path is re-added because udev reported a new WWID, possibly in
+	 * an old uevent. Confirm it with the device before the path can end up
+	 * in the map of another LUN. If that fails, or the path state isn't
+	 * known yet, leave the path out and retrigger udev.
+	 */
+	if ((flags & ADD_PATH_CHECK_WWID) && pp->recheck_wwid == RECHECK_WWID_ON) {
+		const char *reason = NULL;
+
+		if (pp->state == PATH_PENDING)
+			reason = "path state is pending";
+		else if ((pp->state == PATH_UP || pp->state == PATH_GHOST) &&
+			 check_path_wwid(pp) != WWID_CHECK_MATCH)
+			reason = "wwid not confirmed by device";
+
+		if (reason) {
+			struct config *conf;
+
+			condlog(2, "%s: not adding path, %s, wwid '%s'",
+				pp->dev, reason, pp->wwid);
+			memset(pp->wwid, 0, WWID_SIZE);
+			pp->initialized = INIT_MISSING_UDEV;
+			conf = get_multipath_config();
+			pp->tick = conf->retrigger_delay;
+			put_multipath_config(conf);
+			goto fail;
+		}
+	}
 	mpp = find_mp_by_wwid(vecs->mpvec, pp->wwid);
 	if (mpp && pp->size && mpp->size != pp->size) {
 		condlog(0, "%s: failed to add new path %s, device size mismatch", mpp->alias, pp->dev);
@@ -1375,7 +1416,7 @@ rescan:
 	if (ro == 1)
 		mpp->force_readonly = 1;
 
-	if (!need_do_map)
+	if (!(flags & ADD_PATH_LOAD_MAP))
 		return 0;
 
 	if (!dm_map_present(mpp->alias)) {
@@ -1656,6 +1697,7 @@ uev_update_path (struct uevent *uev, struct vectors * vecs)
 	struct path * pp;
 	struct config *conf;
 	int needs_reinit = 0;
+	unsigned int reinit_flags = ADD_PATH_LOAD_MAP;
 
 	switch ((rc = change_foreign(uev->udev))) {
 	case FOREIGN_OK:
@@ -1706,6 +1748,7 @@ uev_update_path (struct uevent *uev, struct vectors * vecs)
 				uev->kernel, wwid, pp->wwid);
 			ev_remove_path(pp, vecs, 1);
 			needs_reinit = 1;
+			reinit_flags = ADD_PATH_LOAD_MAP | ADD_PATH_CHECK_WWID;
 			goto out;
 		} else if (pp->initialized == INIT_PARTIAL) {
 			udev_device_unref(pp->udev);
@@ -1789,7 +1832,7 @@ out:
 	}
 	/* pp->initialized must not be INIT_PARTIAL if needs_reinit is set */
 	if (needs_reinit)
-		retval = uev_add_path(uev, vecs, 1);
+		retval = uev_add_path(uev, vecs, reinit_flags);
 	return retval;
 }
 
@@ -1911,7 +1954,7 @@ uev_trigger (struct uevent * uev, void * trigger_data)
 	}
 
 	if (!strncmp(uev->action, "add", 3))
-		r += uev_add_path(uev, vecs, 1);
+		r += uev_add_path(uev, vecs, ADD_PATH_LOAD_MAP);
 	if (!strncmp(uev->action, "remove", 6))
 		r += uev_remove_path(uev, vecs, 1);
 	if (!strncmp(uev->action, "change", 6))
@@ -3015,7 +3058,7 @@ update_uninitialized_path(struct vectors * vecs, struct path * pp)
 		pthread_cleanup_pop(1);
 		/* INIT_OK implies ret == PATHINFO_OK */
 		if (pp->initialized == INIT_OK) {
-			ev_add_path(pp, vecs, 1);
+			ev_add_path(pp, vecs, ADD_PATH_LOAD_MAP);
 			pp->tick = 1;
 		} else if (ret == PATHINFO_SKIPPED) {
 			int i;
@@ -3036,7 +3079,7 @@ update_uninitialized_path(struct vectors * vecs, struct path * pp)
 					CHECK_PATH_REMOVED :
 					CHECK_PATH_SKIPPED;
 		}
-		ev_add_path(pp, vecs, 1);
+		ev_add_path(pp, vecs, ADD_PATH_LOAD_MAP);
 		pp->tick = 1;
 	}
 	return CHECK_PATH_CHECKED;
diff --git a/multipathd/main.h b/multipathd/main.h
index b66208ec..3ea68b20 100644
--- a/multipathd/main.h
+++ b/multipathd/main.h
@@ -36,7 +36,18 @@ enum daemon_status wait_for_state_change_if(enum daemon_status oldstate,
 					    unsigned long ms);
 void schedule_reconfigure(enum force_reload_types requested_type);
 int need_to_delay_reconfig (struct vectors *);
-int ev_add_path (struct path *, struct vectors *, int);
+/*
+ * ADD_PATH_LOAD_MAP: put the path into a map. Without it, the path is only
+ * added to the multipath structures (merged uevents).
+ * ADD_PATH_CHECK_WWID: the path is being re-added because udev reported a
+ * different WWID than it had before. If recheck_wwid is set, confirm the
+ * WWID with the device before the path is put into a map.
+ */
+enum add_path_flags {
+	ADD_PATH_LOAD_MAP = (1 << 0),
+	ADD_PATH_CHECK_WWID = (1 << 1),
+};
+int ev_add_path(struct path *, struct vectors *, unsigned int);
 int ev_remove_path (struct path *, struct vectors *, int);
 int ev_add_map (char *, const char *, struct vectors *);
 int flush_map(struct multipath *, struct vectors *);
-- 
2.56.0

