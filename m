Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740742;
	b=Tz1gSqaBBOpBUT1ZVMMnf5IwLQ8kyAS9iO7EAh0sQbQFF4v4tQSMZgK3WQHVan69LKpf
	 7NgVNNVkix54VJ+zDy7hbWSZXSPcm0okAqETBIO/jDiMsCg7ZpoAKqw7BNWVco5fFeeaM
	 TAqPgT31Qdv+i6+oq3yjvxKQqzYN3iQygZZ2YmQs3RJ8JdkhRRHumac1g2v8FZOJD9OVx
	 HPUKtHaMh6UMcwdIP7FxVEHUZRGil3R6Xat8vVZbB9CQK+jMsdsZLVJ42+Vgxv35pXOr2
	 uS/TsgHNCvB/qN6ASG13q4REtQdr2AIsvm1PBIpnKjnk26Vl23wXKZFztn83BYvxsIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ON5bxwWZ/SNakCCn2YRSBA7sYtpDscGXA8jlsAS2Y9I=;
	b=iyvAgJEVMLYTftbUy8JyQR3bGDo5FRbsfIvMKPOVCiXyRTBHgU5F6T6HFp4Ata6r0Xfs
	 4Jffe1P9foO3szB2UMkp3OEO+s3aV6PUtq88vryfXGxM4yR+DoWK8yUMDIoXD3whOq6fd
	 SKHA7G5+uo/va+N2Rha0b4mLJ6RcuTbsfa1gSwyNpQNjaZpGTeBszI0kp+kmljfqXhadB
	 /5hXUppLlrHTCSgFcrKYaUI3JbRMAclykKIdu3RRIOXocM4Wq560DAUuwUkE7NJNapbJ7
	 oxRK/tmRXMTVRvy4xfeEGu/VCg01TsLMjzi8gm5QhSPLU0eRbD8WEBkSHCoEi2EVnng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=J84X1nZT;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C451606A335
	for <dm-devel@lists.linux.dev>; Tue,  8 Dec 2026 14:39:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C451606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=J84X1nZT
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso3762643f8f.3
        for <dm-devel@lists.linux.dev>; Tue, 08 Dec 2026 06:39:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796740740; x=1797345540; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ON5bxwWZ/SNakCCn2YRSBA7sYtpDscGXA8jlsAS2Y9I=;
        b=J84X1nZT1DrO8WTXzWbz/b7fZSUJzHjtxM0+ebLXweDGc6VUDsNQBfc5Eg/uI3+aBv
         zVrI63Sq1BgoQeDIKGjtmHY3RUYSm7WPx0kWcKMxQ2vGYqrXswS8oxw/ukCSqU7r2LoT
         +wafS5UhOgpbQUe8bcG8CmM6UyDGyhV2Hn38y6Djbc0ia+aMso1mqKVbPahobfVO8vR+
         zWG1ixmkuHnlTJ9acTpSF/MYMywRDZPamvbkzEpMvcgyuXMcRxsOA6a20XFQIksHYgiC
         s0pD9xDbDWCNnBQo29sPRyk5wtKhNkxHoiZnsEL85/CxtcSrOTP2NE1UshKBGGaln6v8
         jpeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740740; x=1797345540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ON5bxwWZ/SNakCCn2YRSBA7sYtpDscGXA8jlsAS2Y9I=;
        b=IZeHvZDFCXqYi7ZAhHDJoCtcbh6Wb/7ZINiMunLtLn2cj29ZsH5u24sjDaP8Fysdpy
         XSCJod2rGoLj8cVejCo95jz9jlrbmS5j6/Dgk8O6QN0Y8yIicYta2bnIIBuSV1pT3EVu
         n7dk04h1sRaYtrEXwDg6o8gxxFz6vtWfZwl7Q7SESqvyiPNYrya1PB1ubHLaYhWXRTHc
         uKkb8gotXcS9uHzFHZIAgpLH6VxMcw8JHah3FGhTxLGQISX2QbgdHHC4S3GP7Qs+pHo5
         GCmnGyS0wn30rYhSDCDcUTv9Rhiupzv3kA5lV9545uZyahUYpyGULtErrS/Gk5ZlVrlp
         isBg==
X-Gm-Message-State: AB4q+uFyAjSyGB0hoWCogBtfAAVWFERTk3BjIDqEwjWGpLiIlSGrxnpQ
	BX5uJf0OTiHKDHlW5XSfRV0NWSPug8GMiA/L+yQQba5jhvz8iQGb9ynswTJqY9sLZoc=
X-Gm-Gg: AZFdTZevHo3YcPDIOpN/rVy0EZFWvB41akPkp714wdvdm6UVJjWSMhVpey1SGpTEPMD
	qDIpw8xoq4qcFM+oI34pvsid/htEq9a0RDrWWJSIRU7xRr9mjtGvu1UAm5BRATs3O8JA32AVj+h
	vtFaKcPEVihkotpF74fp0P0r+2B4+Eq+WmrUEwwyyxBl1533J3lGbvZgZviJuxdi/iJz/hC21wE
	AB7clq3xJwmUWfIUy6xgIy3UGP6CMv2oOX48ZusfYPGdUQq87Wuw/PbLHBu6nutGKPInhi+1Kxp
	CzVjGOfjxBoPuHStZfER28OqtG/xujLWTSE/eA6EdW/krOPEc+6Eei8ut1MZ2JwBmPrLKvVoE4B
	dR44GhzrD8qh08fQmTpZBD6ESx8XHJYWipImoKeReOZgn98Oy7eMmueA1TmSAP415MFheBMfy52
	QcKz8GIoamEIbZJUC1Nsh7kFTipnSf8z/AcQiqUUBOMe+Px19u75x0CduJlydx1i6/G/wMJsyIQ
	mN0Fb1rVnqlixnKKu6kKQsXRoxppCdBYL6QaU4e5RQd2pVh8SEWFFOYgbFddB0ijGQ14nE9bJYP
	dmt0lhntUvlh1mbfet0HssL7WmENqVJnHE3LPIrI8xcTJGU+87+cmrtNe4DzQdWTE8qLF06k8RT
	PK8md7C7JkOH+2Tb/vA==
X-Received: by 2002:a05:6000:29ca:b0:4cd:b144:5cfc with SMTP id ffacd0b85a97d-4d1ea1d5f47mr21083018f8f.33.1796740739813;
        Tue, 08 Dec 2026 06:38:59 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d172f363b8sm31536570f8f.22.2026.12.08.06.38.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:38:59 -0800 (PST)
From: Martin Wilck <martin.wilck@suse.com>
X-Google-Original-From: Martin Wilck <mwilck@suse.com>
To: Christophe Varoqui <christophe.varoqui@opensvc.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: dm-devel@lists.linux.dev,
	Martin Wilck <mwilck@suse.com>
Subject: [PATCH v3 2/3] libmultipath: unmangle WWIDs if necessary
Date: Tue,  8 Dec 2026 15:13:05 +0100
Message-ID: <20261208141307.224909-3-mwilck@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208141307.224909-1-mwilck@suse.com>
References: <20261208141307.224909-1-mwilck@suse.com>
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

Recent vulnerability reports have modified the output of sg_inq for
the the WWID in the udev property ID_SERIAL of certain devices [1], for
cases in which the device-provided WWID contains characters that are not
allowed in device nodes, such as comma or semicolon.

This causes 2 problems for multipath-tools:

1) The WWID is now different than before, and doesn't match existing
entries in /etc/multipath/wwids and /etc/multipath/bindings. This can
cause multipath maps not to be assembled at all, in particular if
"find_multipaths strict" is set multipath.conf, or alias mismatches.

2) In certain situations, multipath or multipathd determine the WWID from
the map (DM_UUID) and not from the path. This happens e.g. when an "add"
uevent is recevied for a map that has no known paths, or when "multipath
-U" is run from udev rules. libdevmapper automatically "mangles" device
UUIDs when it creates maps in order to avoid issues with illegal characters
in device nodes or udev symlinks. When it reads the WWIDs back, it
"unmangles" these strings by default, meaning that a WWID that actually
contains a mangled sequence such as `\x2c` will be returned with this
sequence replaced by a comma [2]. This can cause mismatches between map and
path WWID, with the effect that multipath or multipathd fail and remove the
paths from the map. This happens for every path, making the map unusable.

Problem 2) could be fixed by explicitly requesting the unmangled
device-mapper UUID from device-mapper when gathering information about a
map. But this leaves problem 1). Asking libdevmapper not to mangle names
during device creation is another possibility, but it causes issues with
udev symlink names etc. elsewhere, which we should strictly avoid.

Instead, solve the issue by unmangling WWIDs in libmultipath. This comes
with another problem: in libmultipath, we don't know for sure whether or
not given WWID had been mangled by by udev or similar tools like scsi_id or
sg_inq. We just query the ID_SERIAL udev property, which is set by udev
rules from device properties, some of which (like T10 vendor ID and SCSI
name string) are mangled by udev, and some not (like NAA designators). Both
`uid_attribute` and the udev rules can be customized by users, aggravating
the problem. Unmangling a WWID that hadn't been mangled in the first place
causes other issues, and while highly unusual, it is not forbidden that
e.g. the physical model ID contain `\xHH` character sequences.

This patch therefore adopts a multi-stage approach:

1. If the WWID contains a forbidden character, it can't be mangled by udev,
   use original WWID.
2. If it doesn't contain a `\xHH` sequence, it isn't mangled, use original.
3. If the unmangled WWID is known in the WWIDs file, use it.
4. If the original WWID is known in the WWIDs file, use it.
5. If in doubt, use the unmangled WWID.

IOW, option 5) is applied when a WWID is encountered that contains no
forbidden characters and at least one `\xHH` sequence, and which doesn't
appear in the WWIDs file in either unmangled or not-unmangled form. This
can still be wrong in unusual circumstances, but as the WWID appears
to be new, it shouldn't cause disruption as in case 2) above.

The unmangled WWID can contain characters which are not in udev's
whitelist. This patch again "mangles" only unprintable characters to `_`,
in order to avoid issues with symlink names. Whether or not that's correct
is debatable, but as it occurs before map creation, it's unlikely to cause
problems. In accordance with systemd code, multi-byte unicode (UTF-8)
characters are not mangled.

[1] sg3_utils commit 2fe1452 ("sg_inq: --export output conformance for SCSI
name string and ATA fields (github: PR #83); Apply udev-conforming
character encoding to VPD 0x83 designator type 8 (SCSI name string) and the
T10 vendor ID ATA subfield, matching the encoding already used by
designator types 0 and 1 since commit 4d770f1")

[2] See e.g. the documentation for the --manglename option in dmsetup(8).

Signed-off-by: Martin Wilck <mwilck@suse.com>
---
 libmultipath/discovery.c | 105 +++++++++++++++++++++++++++++++++++++--
 libmultipath/discovery.h |   1 +
 2 files changed, 102 insertions(+), 4 deletions(-)

diff --git a/libmultipath/discovery.c b/libmultipath/discovery.c
index 344da19..a03fc17 100644
--- a/libmultipath/discovery.c
+++ b/libmultipath/discovery.c
@@ -37,6 +37,7 @@
 #include "print.h"
 #include "strbuf.h"
 #include "pgpolicies.h"
+#include "wwids.h"
 
 #define VPD_BUFLEN 4096
 
@@ -45,6 +46,103 @@ struct vpd_vendor_page vpd_vendor_pages[VPD_VP_ARRAY_SIZE] = {
 	[VPD_VP_HP3PAR]	= { 0xc0, "hp3par" },
 };
 
+/* from libdm/libdm-common.c; license: LGPL-2.1-only */
+static bool _is_whitelisted_char(char c)
+{
+	/*
+	 * Actually, DM supports any character in a device name.
+	 * This whitelist is just for proper integration with udev.
+	 */
+	if ((c >= '0' && c <= '9') || (c >= 'A' && c <= 'Z') ||
+	    (c >= 'a' && c <= 'z') || strchr("#+-.:=@_", c) != NULL)
+		return true;
+
+	return false;
+}
+
+size_t maybe_unmangle_wwid(char new_wwid[WWID_SIZE], const char *wwid)
+{
+	char buf[WWID_SIZE], *dst;
+	const char *src;
+	bool mangled = false, invalid = false;
+	size_t rc, len;
+
+	if (!wwid) {
+		*new_wwid = '\0';
+		return 0;
+	}
+
+	/* this might be > WWID_SIZE - 1 */
+	len = strlen(wwid);
+	/*
+	 * A correctly mangled string doesn't contain invalid characters.
+	 * In particular, if the original string contained `\xXY`, it will
+	 * itself be mangled to '\x5cxXY`.
+	 */
+	/* clang-format off */
+	for (src = wwid, dst = buf;
+	     dst - buf < WWID_SIZE - 1 && *src;
+	     src++, dst++) {
+		/*clang-format on */
+		if (_is_whitelisted_char(*src)) {
+			*dst = *src;
+			continue;
+		}
+		if (*src == '\\') {
+			char hex[3], c;
+
+			/*
+			 * udev mangling always outputs 2-digit hex numbers
+			 * 1-digit would be unprintable, anyway
+			 */
+			if (src + 4 > wwid + len || *(src + 1) != 'x' ||
+			    sscanf(src + 2, "%2[A-Fa-f0-9]", hex) == 0 ||
+			    strlen(hex) != 2) {
+				condlog(3, "%s: wwid \"%s\" contains invalid mangle sequence \"%s\"",
+					__func__, wwid, src);
+				invalid = true;
+				break;
+			}
+			mangled = true;
+			/*
+			 * Set src to the last character of '\xHH'. The src++
+			 * in the loop above will move to the char after it.
+			 */
+			src += 3;
+			c = strtol(hex, NULL, 16);
+			/* Allow non-ascii unicode, but avoid non-printable characters */
+			*dst = (c & 0x80) || isprint(c) ? c : '_';
+		} else {
+			int level = (*src & 0x80) ? 4 : 3;
+
+			condlog(level, "%s: wwid \"%s\" contains illegal character '%02x'",
+				__func__, wwid, (unsigned char)*src);
+			invalid = true;
+			break;
+		}
+	}
+
+	*dst = '\0';
+	/*
+	 * 1. If we found an invalid character, it can't be mangled by udev,
+	 *    use original WWID.
+	 * 2. If we didn't found a `\xHH`, it isn't mangled, use original.
+	 * 3. If the unmangled WWID is known, use it.
+	 * 4. If the original WWID is known, use it.
+	 * 5. If in doubt, use the unmangled WWID.
+	 */
+	if (invalid || !mangled ||
+	    (check_wwids_file(buf, 0) && !check_wwids_file(wwid, 0))) {
+		rc = strlcpy(new_wwid, wwid, WWID_SIZE);
+		condlog(4, "%s: kept WWID \"%s\"", __func__, new_wwid);
+	} else {
+		rc = strlcpy(new_wwid, buf, WWID_SIZE);
+		condlog(3, "%s: unmangled WWID \"%s\" -> \"%s\"", __func__,
+			wwid, new_wwid);
+	}
+	return rc;
+}
+
 int
 alloc_path_with_pathinfo (struct config *conf, struct udev_device *udevice,
 			  const char *wwid, int flag, struct path **pp_ptr)
@@ -65,8 +163,7 @@ alloc_path_with_pathinfo (struct config *conf, struct udev_device *udevice,
 	if (!pp)
 		return PATHINFO_FAILED;
 
-	if (wwid)
-		strlcpy(pp->wwid, wwid, sizeof(pp->wwid));
+	maybe_unmangle_wwid(pp->wwid, wwid);
 
 	if (safe_sprintf(pp->dev, "%s", devname)) {
 		condlog(0, "pp->dev too small");
@@ -2163,8 +2260,8 @@ get_udev_uid(struct path * pp, const char *uid_attribute, struct udev_device *ud
 	value = udev_device_get_property_value(udev, uid_attribute);
 	if ((!value || strlen(value) == 0) && pp->can_use_env_uid)
 		value = getenv(uid_attribute);
-	if (value && strlen(value)) {
-		len = strlcpy(pp->wwid, value, WWID_SIZE);
+	if (value && *value) {
+		len = maybe_unmangle_wwid(pp->wwid, value);
 		if (len >= WWID_SIZE) {
 			len = fix_broken_nvme_wwid(pp, value, WWID_SIZE);
 			if (len > 0)
diff --git a/libmultipath/discovery.h b/libmultipath/discovery.h
index 2ef1d94..4e9c5ae 100644
--- a/libmultipath/discovery.h
+++ b/libmultipath/discovery.h
@@ -30,6 +30,7 @@
 
 struct config;
 
+size_t maybe_unmangle_wwid(char new_wwid[WWID_SIZE], const char *wwid);
 int path_discovery (vector pathvec, int flag);
 int path_get_tpgs(struct path *pp); /* This function never returns TPGS_UNDEF */
 int do_tur (char *);
-- 
2.56.1

