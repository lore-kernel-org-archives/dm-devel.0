Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692212;
	b=LF+PnG4l7qmC2O1q6Yks55rCS1O/e63eG0TgyngWRIr1xDSvbf6BzGmXJcAfpgWWbped
	 9ibMwY7N/iTBL8dDnDkOFJbqPS4TrJRWUmiYQK8Ujm4aRYVhqc4L/B9U36uNhmrFLBSQc
	 9ItMwlj6da6gKPPnnWnaqUAbsq7hFcfiyXDZx8b1qgSzk89jhsJfAeuPD/4EfWfvpEp9Q
	 K9hqYXmK3i+5Nl6NKC+HFfdNfugGB4fdC047H5iud4H19cCo0YaF51zNYW3Z+DSH+dhV4
	 HXQB9dwsyrGxQiR8Tw8Rrew8sAana2UbOvo62bkQGeTtygiBf+Bb4Cx+IpMN8Do7VZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692212;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=VBKJr5SzHO5sB4Sc/JefgMb/3E9Y4HqLaVGj4dQ650g=;
	b=BF5d0q2HhVL9Mgi+yWKQywsZPJrMv6hVozWRLpawM77quaoCyrlKqIff6Yr2+OuLMLzy
	 BlgUjk6L1SLBiIMOgUn2GuJMqMn+90Ox60SkXop1lo8TPAIneijWoUBhF2+6Otta+A+fS
	 OWm7tHWbAXj2s44r751PNRQfsqtpntnTD2tavuq7wCxAtEEWqOAABeGQ3puEiSFrqkUSi
	 8pf8udYENgjRcbHWMEKMr03fAevF3Ds8w+wZaanz+noTnnf9DutDLn6QwE8OzxLZ849Rs
	 jmMfCyhanQzN8ccdRX1nbv1NKqMQrXrKW0du6EbSNxCGafyTpyTSdSuzZ4j5eKlg8lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DZnJvJIJ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88776606A32D
	for <dm-devel@lists.linux.dev>; Tue,  8 Dec 2026 01:10:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88776606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DZnJvJIJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796692210;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=VBKJr5SzHO5sB4Sc/JefgMb/3E9Y4HqLaVGj4dQ650g=;
	b=DZnJvJIJxO6sTRPC1lY75Mo5/QOC8CF0zrhXdJr5ZcFcOHNnU6zghkCnY0V9COBK5nhNQz
	5rPtbYtrJUgKw4v3k6Y+KV7tbAecg0ojx4hWgp+HvnJS3q9sC+5hyTGym8ppg4wG6y23if
	BNnS+XZ+f9lqdqGnSoDVm2h1p8AOixY=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-213-dDXgWxVfOv63Ir7uslMStQ-1; Tue,
 8 Dec 2026 01:10:08 +0000
X-MC-Unique: dDXgWxVfOv63Ir7uslMStQ-1
X-Mimecast-MFC-AGG-ID: dDXgWxVfOv63Ir7uslMStQ_1796692207
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D1C5B19775FA;
	Tue,  8 Dec 2026 01:10:06 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 6306630003A1;
	Tue,  8 Dec 2026 01:10:06 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6B81A5p13841626
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 7 Dec 2026 20:10:05 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6B81A0Vq3841590;
	Mon, 7 Dec 2026 20:10:00 -0500
Date: Mon, 7 Dec 2026 20:10:00 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: mwilck@suse.de
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>,
        dm-devel@lists.linux.dev, Martin Wilck <mwilck@suse.com>
Subject: Re: [PATCH v2 2/3] libmultipath: unmangle WWIDs if necessary
Message-ID: <axdY6M7MldfU5qkB@redhat.com>
References: <20261006204530.993731-1-mwilck@suse.de>
 <20261006204530.993731-3-mwilck@suse.de>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261006204530.993731-3-mwilck@suse.de>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: G-0ckEBy8xb5KiBMBeea7to9fU0tT-j3cK6gpX-tQrY_1796692207
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Oct 06, 2026 at 10:45:22PM +0200, mwilck@suse.de wrote:
> From: Martin Wilck <mwilck@suse.com>
> 
> Recent vulnerability reports have modified the output of sg_inq for
> the the WWID in the udev property ID_SERIAL of certain devices [1], for
> cases in which the device-provided WWID contains characters that are not
> allowed in device nodes, such as comma or semicolon.
> 
> This causes 2 problems for multipath-tools:
> 
> 1) The WWID is now different than before, and doesn't match existing
> entries in /etc/multipath/wwids and /etc/multipath/bindings. This can
> cause multipath maps not to be assembled at all, in particular if
> "find_multipaths strict" is set multipath.conf, or alias mismatches.
> 
> 2) In certain situations, multipath or multipathd determine the WWID from
> the map (DM_UUID) and not from the path. This happens e.g. when an "add"
> uevent is recevied for a map that has no known paths, or when "multipath
> -U" is run from udev rules. libdevmapper automatically "mangles" device
> UUIDs when it creates maps in order to avoid issues with illegal characters
> in device nodes or udev symlinks. When it reads the WWIDs back, it
> "unmangles" these strings by default, meaning that a WWID that actually
> contains a mangled sequence such as `\x2c` will be returned with this
> sequence replaced by a comma [2]. This can cause mismatches between map and
> path WWID, with the effect that multipath or multipathd fail and remove the
> paths from the map. This happens for every path, making the map unusable.
> 
> Problem 2) could be fixed by explicitly requesting the unmangled
> device-mapper UUID from device-mapper when gathering information about a
> map. But this leaves problem 1). Asking libdevmapper not to mangle names
> during device creation is another possibility, but it causes issues with
> udev symlink names etc. elsewhere, which we should strictly avoid.
> 
> Instead, solve the issue by unmangling WWIDs in libmultipath. This comes
> with another problem: in libmultipath, we don't know for sure whether or
> not given WWID had been mangled by by udev or similar tools like scsi_id or
> sg_inq. We just query the ID_SERIAL udev property, which is set by udev
> rules from device properties, some of which (like T10 vendor ID and SCSI
> name string) are mangled by udev, and some not (like NAA designators). Both
> `uid_attribute` and the udev rules can be customized by users, aggravating
> the problem. Unmangling a WWID that hadn't been mangled in the first place
> causes other issues, and while highly unusual, it is not forbidden that
> e.g. the physical model ID contain `\xHH` character sequences.
> 
> This patch therefore adopts a multi-stage approach:
> 
> 1. If the WWID contains a forbidden character, it can't be mangled by udev,
>    use original WWID.
> 2. If it doesn't contain a `\xHH` sequence, it isn't mangled, use original.
> 3. If the unmangled WWID is known in the WWIDs file, use it.
> 4. If the original WWID is known in the WWIDs file, use it.
> 5. If in doubt, use the unmangled WWID.
> 
> IOW, option 5) is applied when a WWID is encountered that contains no
> forbidden characters and at least one `\xHH` sequence, and which doesn't
> appear in the WWIDs file in either unmangled or not-unmangled form. This
> can still be wrong in unusual circumstances, but as the WWID appears
> to be new, it shouldn't cause disruption as in case 2) above.
> 
> The unmangled WWID can contain characters which are not in udev's
> whitelist. This patch again "mangles" only unprintable characters to `_`,
> in order to avoid issues with symlink names. Whether or not that's correct
> is debatable, but as it occurs before map creation, it's unlikely to cause
> problems. In accordance with systemd code, multi-byte unicode (UTF-8)
> characters are not mangled.
> 
> [1] sg3_utils commit 2fe1452 ("sg_inq: --export output conformance for SCSI
> name string and ATA fields (github: PR #83); Apply udev-conforming
> character encoding to VPD 0x83 designator type 8 (SCSI name string) and the
> T10 vendor ID ATA subfield, matching the encoding already used by
> designator types 0 and 1 since commit 4d770f1")
> 
> [2] See e.g. the documentation for the --manglename option in dmsetup(8).
> 
> Signed-off-by: Martin Wilck <mwilck@suse.com>
> ---
>  libmultipath/discovery.c | 99 ++++++++++++++++++++++++++++++++++++++--
>  libmultipath/discovery.h |  1 +
>  2 files changed, 96 insertions(+), 4 deletions(-)
> 
> diff --git a/libmultipath/discovery.c b/libmultipath/discovery.c
> index 344da19..a52f4c3 100644
> --- a/libmultipath/discovery.c
> +++ b/libmultipath/discovery.c

[...]

> +size_t maybe_unmangle_wwid(char new_wwid[WWID_SIZE], const char *wwid)
> +{
> +	char buf[WWID_SIZE], *dst;
> +	const char *src;
> +	bool mangled = false, invalid = false;
> +	size_t rc, len;
> +
> +	if (!wwid) {
> +		*new_wwid = '\0';
> +		return 0;
> +	}
> +
> +	/* this might be > WWID_SIZE - 1 */
> +	len = strlen(wwid);
> +	/*
> +	 * A correctly mangled string doesn't contain invalid characters.
> +	 * In particular, if the original string contained `\xXY`, it will
> +	 * itself be mangled to '\x5cxXY`.
> +	 */
> +	/* clang-format off */
> +	for (src = wwid, dst = buf;
> +	     dst - buf < WWID_SIZE - 1 && *src;
> +	     src++, dst++) {
> +		/*clang-format on */
> +		if (_is_whitelisted_char(*src)) {
> +			*dst = *src;
> +			continue;
> +		}
> +		if (*src == '\\') {
> +			char hex[3], c;
> +
> +			/*
> +			 * udev mangling always outputs 2-digit hex numbers
> +			 * 1-digit would be unprintable, anyway
> +			 */
> +			if (src + 4 > wwid + len || *(src + 1) != 'x' ||
> +			    sscanf(src + 2, "%2[A-Fa-f0-9]", hex) == 0 ||
> +			    strlen(hex) != 2) {
> +				condlog(3, "%s: wwid \"%s\" contains invalid mangle sequence \"%s\"",
> +					__func__, wwid, src);
> +				invalid = true;
> +				break;
> +			}
> +			mangled = true;
> +			src += 1 + strlen(hex);

Nitpick: we know setlen(hex) is 2 here, so we can just use "src += 3"
with a comment explaining that this makes the next loop check the
character after "\xHH"

> +			c = strtol(hex, NULL, 16);
> +			/* Allow non-ascii unicode, but avoid non-printable characters */
> +			*dst = (c & 0x80) || isprint(c) ? c : '_';
> +		} else {
> +			condlog(3, "%s: wwid \"%s\" contains illegal character '%02x'",
> +				__func__, wwid, (unsigned char)*src);

Red Hat uses scsi_id, which has a small issue here. It has always
mangled invalid characters to '_', but it doesn't mangle multibyte utf-8
characters. This function works with it, but it will trigger a warning
whenever a scsi_id returned wwid has an un-escaped multi-byte utf-8
character.

To make it accept wwids from either sg_inq or scsi_id, we could just
except (c & 0x80) characters in _is_whitelisted_char(), (trusting
scsi_id to validate the utf-8 characters). Alternatively we could still
set "invalid = true" here, but only print the illegal character message
if !(c & 0x80). But that would produce the odd effect that a scsi_id
returned wwid that contains a real \xHH sequence would get it unmangled
by multipath if it came before any multi-byte utf-8 characters, but not
after.

> +			invalid = true;
> +			break;
> +		}
> +	}
> +
> +	/*
> +	 * 1. If we found an invalid character, it can't be mangled by udev,
> +	 *    use original WWID.
> +	 * 2. If we didn't found a `\xHH`, it isn't mangled, use original.
> +	 * 3. If the unmangled WWID is known, use it.
> +	 * 4. If the original WWID is known, use it.
> +	 * 5. If in doubt, use the unmangled WWID.
> +	 */
> +	if (invalid || !mangled ||
> +	    (check_wwids_file(buf, 0) && !check_wwids_file(wwid, 0))) {
> +		rc = strlcpy(new_wwid, wwid, WWID_SIZE);
> +		condlog(4, "%s: kept WWID \"%s\"", __func__, new_wwid);
> +	} else {
> +		*dst = '\0';

Don't we need to NULL terminate buf before we pass it to
check_wwids_file()?

-Ben

> +		rc = strlcpy(new_wwid, buf, WWID_SIZE);
> +		condlog(3, "%s: unmangled WWID \"%s\" -> \"%s\"", __func__,
> +			wwid, new_wwid);
> +	}
> +	return rc;
> +}
> +
>  int
>  alloc_path_with_pathinfo (struct config *conf, struct udev_device *udevice,
>  			  const char *wwid, int flag, struct path **pp_ptr)
> @@ -65,8 +157,7 @@ alloc_path_with_pathinfo (struct config *conf, struct udev_device *udevice,
>  	if (!pp)
>  		return PATHINFO_FAILED;
>  
> -	if (wwid)
> -		strlcpy(pp->wwid, wwid, sizeof(pp->wwid));
> +	maybe_unmangle_wwid(pp->wwid, wwid);
>  
>  	if (safe_sprintf(pp->dev, "%s", devname)) {
>  		condlog(0, "pp->dev too small");
> @@ -2163,8 +2254,8 @@ get_udev_uid(struct path * pp, const char *uid_attribute, struct udev_device *ud
>  	value = udev_device_get_property_value(udev, uid_attribute);
>  	if ((!value || strlen(value) == 0) && pp->can_use_env_uid)
>  		value = getenv(uid_attribute);
> -	if (value && strlen(value)) {
> -		len = strlcpy(pp->wwid, value, WWID_SIZE);
> +	if (value && *value) {
> +		len = maybe_unmangle_wwid(pp->wwid, value);
>  		if (len >= WWID_SIZE) {
>  			len = fix_broken_nvme_wwid(pp, value, WWID_SIZE);
>  			if (len > 0)
> diff --git a/libmultipath/discovery.h b/libmultipath/discovery.h
> index 2ef1d94..4e9c5ae 100644
> --- a/libmultipath/discovery.h
> +++ b/libmultipath/discovery.h
> @@ -30,6 +30,7 @@
>  
>  struct config;
>  
> +size_t maybe_unmangle_wwid(char new_wwid[WWID_SIZE], const char *wwid);
>  int path_discovery (vector pathvec, int flag);
>  int path_get_tpgs(struct path *pp); /* This function never returns TPGS_UNDEF */
>  int do_tur (char *);
> -- 
> 2.55.0

