Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760163;
	b=Z2y+DtSEKGZPujEaHlWiPfI4vvGw2jAURzqdJGIU97s9xs6poQiYzH+bhVoNCVykPOim
	 xvRo9L1mH5RL0l9zxjhNVBfvNV9oZ7N4jPB7aYAf5zDisvlWjnMy8+28+K2kzASWvqEYU
	 zxA0yMY01oJEzpMCnOmxI8OsTbgrSnev7xakkYRYo4MMPTcqydlHyb0sd45XURXe0YBfd
	 G+Itzy9rbUyspIDPong+qF5ppPHiiXUrw2PwWfhPADGl4kf6/cGyA7D1chnsekICx8ict
	 Nu44/d7rvo/vn/ZhCQGWmRuwY8Pij7kUXS7KGmT9jhGIOtvYUo8DNaYjOiMhsy4CSog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760163;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=IF8Q4+bJ3ScU1Ynin252CnSUj5cDP+zAmEipAE4D47Y=;
	b=v6Nm1yuAuyvnlt4yvvKxcHfOwIwYYtzqqBsvnecsZCTUPxzC+XjyKaL0LfnZeJSDV2zD
	 IpV6MvqNWPgSas7BdyWI0IV10GOgRbCW6xpxlinUxS8hMUcL2a0qeEjVAb6uYGJASfoHe
	 Ajh+U+bDWdzghO+APEeb1012WVwQyHSDKqETZymUmzg0A6yZRJnWr+eKIHvVl9smE3igE
	 aqGvRBC85cYVlNeGrkiBtqSy/ptvLlGO57uojteGah2uomR2UsoGMnd2+LRPJlEsijFdn
	 kPghjot1RDnCc04utKBp/4nT73Q9Ymi9pPA2oiqKfMtmUMOEaftH3m26E/xc0SOkXXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cCn5i0V8;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E68E606A31D
	for <dm-devel@lists.linux.dev>; Tue,  8 Dec 2026 20:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E68E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cCn5i0V8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796760161;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=IF8Q4+bJ3ScU1Ynin252CnSUj5cDP+zAmEipAE4D47Y=;
	b=cCn5i0V8eetCQUjw6gMUnxIABGLKdspMbHlydUvWc8yPDHUr7Yp3xvPk5S8yTwCKk8aG5r
	zFC8RkQZ4bBF3VQebzBWivg00qVvfhTA2d88JtqN2IFbiOoYR+DxvbKTJfm+u+sXMqtJ0g
	0CcX4rJ8KJIi89iUDMVsseeMs3HGolM=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-433-GcxF9JCdML-cN12-TeTRDQ-1; Tue,
 8 Dec 2026 20:02:38 +0000
X-MC-Unique: GcxF9JCdML-cN12-TeTRDQ-1
X-Mimecast-MFC-AGG-ID: GcxF9JCdML-cN12-TeTRDQ_1796760157
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 1BDA319365D0;
	Tue,  8 Dec 2026 20:02:37 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 978D530003B0;
	Tue,  8 Dec 2026 20:02:36 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6B8K2Zil193431
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 8 Dec 2026 15:02:35 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6B8K2Yib193414;
	Tue, 8 Dec 2026 15:02:34 -0500
Date: Tue, 8 Dec 2026 15:02:34 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Martin Wilck <martin.wilck@suse.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>,
        dm-devel@lists.linux.dev, Martin Wilck <mwilck@suse.com>
Subject: Re: [PATCH v3 2/3] libmultipath: unmangle WWIDs if necessary
Message-ID: <axhiWnOQpWVUTqTy@redhat.com>
References: <20261208141307.224909-1-mwilck@suse.com>
 <20261208141307.224909-3-mwilck@suse.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261208141307.224909-3-mwilck@suse.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: I4U3kysfORueryyYPurceMDw5d9Wk7Csh4m84LJlUqI_1796760157
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 08, 2026 at 03:13:05PM +0100, Martin Wilck wrote:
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
>  libmultipath/discovery.c | 105 +++++++++++++++++++++++++++++++++++++--
>  libmultipath/discovery.h |   1 +
>  2 files changed, 102 insertions(+), 4 deletions(-)
> 
> diff --git a/libmultipath/discovery.c b/libmultipath/discovery.c
> index 344da19..a03fc17 100644
> --- a/libmultipath/discovery.c
> +++ b/libmultipath/discovery.c
> @@ -37,6 +37,7 @@
>  #include "print.h"
>  #include "strbuf.h"
>  #include "pgpolicies.h"
> +#include "wwids.h"
>  
>  #define VPD_BUFLEN 4096
>  
> @@ -45,6 +46,103 @@ struct vpd_vendor_page vpd_vendor_pages[VPD_VP_ARRAY_SIZE] = {
>  	[VPD_VP_HP3PAR]	= { 0xc0, "hp3par" },
>  };
>  
> +/* from libdm/libdm-common.c; license: LGPL-2.1-only */
> +static bool _is_whitelisted_char(char c)
> +{
> +	/*
> +	 * Actually, DM supports any character in a device name.
> +	 * This whitelist is just for proper integration with udev.
> +	 */
> +	if ((c >= '0' && c <= '9') || (c >= 'A' && c <= 'Z') ||
> +	    (c >= 'a' && c <= 'z') || strchr("#+-.:=@_", c) != NULL)

Like I mentioned elsewhere, allowing (c & 0x80) here would mean that
wwids with both unmangled utf-8 characters and \xHH sequences would
unmangle the \xHH sequences, where this code leaves the wwid untouched,
which can cause problems for device-mapper if the WWID contains a real
(not mangled) \xHH sequence and a utf-8 character. This isn't a thing
that sg_inq can give multipath anymore, but scsi_id can.

It's not a perfect check that the byte is actually part of a valid
multi-byte utf-8 character, but I feel like we can trust udev to
do that check for us, and only pass down a valid wwid, since we
previously did no vetting of the wwid.

-Ben

> +		return true;
> +
> +	return false;
> +}

