Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855793;
	b=10SE/tdyvXBG1caBsnHmMIFe8ger+yKQwAwdBnRj4uEsPYROUq+4CBGg31Eq0DSBC+VK
	 XLC+AW8bXbUuIqM0SAakace0WW5+OQTQDUst0bg868jLUhxNlBxt5uTCRjJBItVESx/I0
	 sQ+lPPXyW+P7FaRwSCtlh8c/1R+r8vBDs+wZFLadoEWdxerYw254svMzo0E76w3zeOBMm
	 0d/MT3jzQs6nmhIK5SN7dNRp5+YgqaRokc8MO4IVRT4bMVc8PTFSgvWcJwEOlrQRuVogl
	 ew1Am2Zwes7JB2feFQaDICvZPDAZwv3lT4Lo6LeYVJgh8gAJoga5T55SsR8es7vDo4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vwBI2LOFJGFQsQpfXk1iE1G7D9bw6yQjT0vniIZ66L4=;
	b=WVl2Of+gw6j9f4DmXbndVc1lKxxcVTCW7a4s1ofILt+nZQABMSakj4jwi4DbVPkQVn+i
	 1wU7Oqi0gAkceBSGcAW8dSgiFq4600/V7C8mXrXvtg7zVCC7QunYvOg9Kh0sclWs5rczL
	 4y6lsTL2s12CkVzu3xR6AOZyS9PiMOU7p8tJMIFHZP3lmf1j3GHp5b02+GO8pm3zmrHsb
	 lMpYP+ig0p7yltazJ+SdBTSq9/JlVHAukSfyxvYeAzCa55fX+a5bJkAR6TCta8IPqJB5h
	 rFbkenHKF8UOLZrzcMzYT/GoXchj8y06FCPJm/3MIPy9ePrzsCVTqhW1P/eC1qUbzBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=dTM0PdBF;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78569606A31D
	for <dm-devel@lists.linux.dev>; Wed,  9 Dec 2026 22:36:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78569606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=dTM0PdBF
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386ab9ab619so2528544eec.1
        for <dm-devel@lists.linux.dev>; Wed, 09 Dec 2026 14:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796855793; x=1797460593; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vwBI2LOFJGFQsQpfXk1iE1G7D9bw6yQjT0vniIZ66L4=;
        b=dTM0PdBFb05jR46VnVQpofq3Idy5NHBGKh3nQQ70TN4OhHTrcp0E4vDhI7GrRSAEHk
         L+tawzbmQflqPQsH/EkAC/xMlwtbg82XVixuVCgClk4yVKdNU3YtNz3NLwqFuiM7Fds0
         wd/ZYfcKl3PYznNhZ4oTKfBT5sus56BiTfHbqyDy1BIiZAIWtE/UJiNTfuGsC5OHcE+K
         o3ywpdbeJRD61Yu312em+V1sCUrYZ/kkKQ8uCzsep7poVv+82hODI0RBTcQG1Ly1Qwgn
         fvlsEMPHQEXcFOYI2CK9x6oaqwzTOy/CN1PUVPlwAi4b8ZyyBPuX3UTMumjE//8HWgfr
         HCCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855793; x=1797460593;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vwBI2LOFJGFQsQpfXk1iE1G7D9bw6yQjT0vniIZ66L4=;
        b=LEmxk5kahM+9rgMug5yV2d7NfZxpff68XHSEKjrEbfmNAN9iJU2b5rNY2YRxSippwp
         1CW5AVqhv/izMkJiLaCMsWgoAohtBzPqK7asCMH94+qrOypita3gPOAvs1tYexWQhIb8
         FP0DSc60Knnx/7KoUZzvNmDnqyDvzLvU3MKXaDBec6GdT5Ilv+oIpE2aEW9Piv84sK6R
         O+j9UKMTooTj6Vlg1yrX/f9DC4P9UUoKt00QOJwLJ7mgspZwPGc5BmNp6+XmRzcgPFEt
         ost41jXrez+blMCM/yO5sdtY6MHvckoSC21IqrsOlBVnqQ+15zo5RD1Rx1h5JPqskXdi
         /LcA==
X-Gm-Message-State: AB4q+uFgMeFBLwq47rK03nqo/yVTgT1VJcdDuD114xZiUdUiOD69+76b
	AM2GLCdNq6ltTZAToyz6JCh5mkxdGHBBUsPY5Kpx+SGu40g4lBv1xiUvl8SwKQRzRJIPtj7hFk5
	QEq4eJ8d3aKqna7MXtOvjF5AqI3XCn9Pmwf1Ot25Pxkbp8jbd1XeR18tg2mB0asGJMpAs1Bnaw5
	fCJCd5HKnROrhHmkRSeASHkH+9RWZiVSnw9qs1xAmzdaYGxz0=
X-Gm-Gg: AZFdTZfPOsQnBA7INA5jmaLE48/SEvsV7g+LcbNwp7F9YUOe60G4tJOljd3teBMPfU1
	wmPJfNDCeLZqKdrm7+ezqsNyz9lMQlwK0GjLFBk8jzasX8KxC1ciu61b0galbIf0/jm5fUml7Mi
	y9SNInDiHYnputFNkbYyW+IcLVPiQ12wkJycLw/Pio7xHzPjlO5xxgjFTe2G5tnb6BpkCJeHxcx
	Q1rJvUOIeV9nybs35j6rst0jgzu8PLunybtuuqJSECI7LvTdszJRgrH2CivnTbg+jPtRZaQkB6n
	cgiZkAXcrhAUmO5cbpEanCcnu/h8rdLdYYoRGFTptRoJB076eLmHBpPDEDqwBOLpGyZ2kp7tjMQ
	BTizCR0PIVq5DRam2ozFwzpv7gnKzwkzpGqxixpnMjMpf+uIgmndWdQvWK6q9GesXBgAgbBJfgj
	56b7TZw7pto/kvMzvk0FOirZrUi+JITtcwY/JF9p4HUxhTPKgaPbHqXj2nMtHn/XbiaKOjh1rj4
	jNONDXx5roxu9eHbmkQwI7A8EB9Cq07RPX1iu9g7Ft8/PdbJ/67t+d4aF636hEq3JjQg1C6iwSO
	Emv+U97AesWD2U2764gUggyZ3a7/ArstEIJvaa10vcDxwdmZSPo96PA9ihjl7iKb/IJ8kMKTnlJ
	O/Z+b6wqoy9BVXXUE6dkyNTNi9u4ZTxXxeCJRPBO76NTrHQGz6DdoAuF48d5SgeqKOd1dctOGR0
	LN20QrR1+jP4ndaZi3RB+hhTsvkQ==
X-Received: by 2002:a05:7301:6188:10b0:389:9468:48c9 with SMTP id 5a478bee46e88-389bc129bd4mr3441703eec.0.1796855792226;
        Wed, 09 Dec 2026 14:36:32 -0800 (PST)
Received: from brian--MacBookPro18.purestorage.com ([170.85.204.103])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6af15sm12308158eec.11.2026.12.09.14.36.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 14:36:31 -0800 (PST)
From: Brian Bunker <brian@purestorage.com>
To: dm-devel@lists.linux.dev
Cc: Benjamin Marzinski <bmarzins@redhat.com>,
	Martin Wilck <mwilck@suse.com>,
	Christophe Varoqui <christophe.varoqui@opensvc.com>
Subject: [PATCH v6 1/1] multipathd: recheck WWIDs of re-added paths with the device
Date: Wed,  9 Dec 2026 14:36:21 -0800
Message-ID: <20261209223621.78026-2-brian@purestorage.com>
X-Mailer: git-send-email 2.56.0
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

If recheck_wwid is set, confirm the WWID with the
device over SG_IO before such a re-add puts the path into a map, as
recheck_wwid already does when a failed path comes back. If the device
doesn't confirm it, or its WWID can't be read, leave the path out of
the map: orphan it, clear its WWID and mark it INIT_MISSING_UDEV, so
the checker retriggers udev after retrigger_delay and the path is
re-added from fresh data. If the path state is still pending, don't
wait for it: leave the path out and set add_when_online, so the checker
checks the WWID and adds the path once it is up. A path that is down is
checked by recheck_wwid once it comes up.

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
 multipath/multipath.conf.5.in |  8 ++--
 multipathd/cli_handlers.c     |  2 +-
 multipathd/main.c             | 82 +++++++++++++++++++++++++++--------
 multipathd/main.h             | 13 +++++-
 4 files changed, 83 insertions(+), 22 deletions(-)

diff --git a/multipath/multipath.conf.5.in b/multipath/multipath.conf.5.in
index a577dfc8..52a7aa10 100644
--- a/multipath/multipath.conf.5.in
+++ b/multipath/multipath.conf.5.in
@@ -1382,9 +1382,11 @@ The default is: \fB\(dqNONE\(dq\fR
 If set to \fIyes\fR, when a failed path is restored, its wwid is rechecked. If
 the wwid has changed, the path is removed from the current multipath device,
 and re-added as a new path. Multipathd will also recheck a path's wwid if it is
-manually re-added. This option only works for SCSI devices that are configured
-to use the default uid_attribute, \fIID_SERIAL\fR, or sysfs for getting their
-wwid.
+manually re-added, and before re-adding a path whose wwid udev reported as
+changed. If the path isn't up yet, it is added once it comes up. If the
+device doesn't confirm the new wwid, or its wwid can't be read, the path is
+left out of the multipath device and udev is asked to report its wwid again. This option only works for SCSI devices that are configured to use
+the default uid_attribute, \fIID_SERIAL\fR, or sysfs for getting their wwid.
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
index 9bce4d6b..07489ea7 100644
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
@@ -1315,6 +1328,39 @@ ev_add_path (struct path * pp, struct vectors * vecs, int need_do_map)
 		condlog(0, "%s: failed to get path uid", pp->dev);
 		goto fail; /* leave path added to pathvec */
 	}
+	/*
+	 * This path is being re-added because udev reported a different WWID
+	 * than it had before. The uevent may have been queued long before we
+	 * got here, and adding a path to the map of a different LUN corrupts
+	 * data. If recheck_wwid is set, confirm the WWID with the device
+	 * first. If the device doesn't confirm it, or it can't be read, leave
+	 * the path out and let the checker retrigger udev to get a fresh
+	 * WWID. If the path state isn't known yet, don't wait for it: leave
+	 * the path out and let the checker add it once it is up, after it has
+	 * checked the WWID. A path that is down is checked by recheck_wwid
+	 * when it comes up.
+	 */
+	if ((flags & ADD_PATH_CHECK_WWID) && pp->recheck_wwid == RECHECK_WWID_ON) {
+		if (pp->state == PATH_PENDING) {
+			condlog(3, "%s: path state pending, adding path when online",
+				pp->dev);
+			pp->add_when_online = true;
+			return 0;
+		}
+		if ((pp->state == PATH_UP || pp->state == PATH_GHOST) &&
+		    check_path_wwid(pp) != WWID_CHECK_MATCH) {
+			struct config *conf;
+
+			condlog(2, "%s: not adding path, wwid '%s' not confirmed by device",
+				pp->dev, pp->wwid);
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
@@ -1375,7 +1421,7 @@ rescan:
 	if (ro == 1)
 		mpp->force_readonly = 1;
 
-	if (!need_do_map)
+	if (!(flags & ADD_PATH_LOAD_MAP))
 		return 0;
 
 	if (!dm_map_present(mpp->alias)) {
@@ -1656,6 +1702,7 @@ uev_update_path (struct uevent *uev, struct vectors * vecs)
 	struct path * pp;
 	struct config *conf;
 	int needs_reinit = 0;
+	unsigned int reinit_flags = ADD_PATH_LOAD_MAP;
 
 	switch ((rc = change_foreign(uev->udev))) {
 	case FOREIGN_OK:
@@ -1706,6 +1753,7 @@ uev_update_path (struct uevent *uev, struct vectors * vecs)
 				uev->kernel, wwid, pp->wwid);
 			ev_remove_path(pp, vecs, 1);
 			needs_reinit = 1;
+			reinit_flags = ADD_PATH_LOAD_MAP | ADD_PATH_CHECK_WWID;
 			goto out;
 		} else if (pp->initialized == INIT_PARTIAL) {
 			udev_device_unref(pp->udev);
@@ -1789,7 +1837,7 @@ out:
 	}
 	/* pp->initialized must not be INIT_PARTIAL if needs_reinit is set */
 	if (needs_reinit)
-		retval = uev_add_path(uev, vecs, 1);
+		retval = uev_add_path(uev, vecs, reinit_flags);
 	return retval;
 }
 
@@ -1911,7 +1959,7 @@ uev_trigger (struct uevent * uev, void * trigger_data)
 	}
 
 	if (!strncmp(uev->action, "add", 3))
-		r += uev_add_path(uev, vecs, 1);
+		r += uev_add_path(uev, vecs, ADD_PATH_LOAD_MAP);
 	if (!strncmp(uev->action, "remove", 6))
 		r += uev_remove_path(uev, vecs, 1);
 	if (!strncmp(uev->action, "change", 6))
@@ -3015,7 +3063,7 @@ update_uninitialized_path(struct vectors * vecs, struct path * pp)
 		pthread_cleanup_pop(1);
 		/* INIT_OK implies ret == PATHINFO_OK */
 		if (pp->initialized == INIT_OK) {
-			ev_add_path(pp, vecs, 1);
+			ev_add_path(pp, vecs, ADD_PATH_LOAD_MAP);
 			pp->tick = 1;
 		} else if (ret == PATHINFO_SKIPPED) {
 			int i;
@@ -3036,7 +3084,7 @@ update_uninitialized_path(struct vectors * vecs, struct path * pp)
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

