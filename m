Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049003;
	b=WIl87w6lWzy9EBJLS+BUlzLerzWSLJZiyvWg/z95KLqORI7IgO4VKg6jcQyQqhYkuOOZ
	 LKAxSXLTxHXDA2aXbJGFUT9UpvW4OFrx37XV+WyZJ86Y2i/Feu+O0SQ6Megk/eb1M57Dr
	 eblFhePR7e3mRNJzBCdYtxmWJw/ny+u8CyD0Nl4XGX2PGERNtvf3tucxQI2feovZSdq8B
	 AVXC4t80rbGxxEhs8ZwFnXH7NcCKCVbFwjVFRBxmG3dA3xm1Rst/A2IpfDgrSNZ9dlQAq
	 FXHqMX8/Oal8XN+9JlKYZFJBQ0S0Ggsxo7ohsxJuN0lD+fquBaG8SrooZUblMh0zjnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049003;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=uk6+ohii0xF/FT+j7cM5qXAPn5DztuVTN/0xPLPZq/s=;
	b=cZLN5jw4aC4z9R3IYmUJ6fnnPGuFQOJwvTT8VvQqOqob0TezRjR+ZBwsGD71kR88orct
	 EROSXe8qeu+gF8M8L390APqn10nUMyKXbCOuJGCETl1gE1Gg/y1js8iG55DIpHYHJG/Md
	 ZEu7mjghmAUm7xAMmBhn/XjiBm89mhzhoooraxYz+GrUzdajYML0Qrala/KuXepYNa6HY
	 bhfewjZvUYsQCQQDAHU2Vm8BjIa0MKUhT5CaSlb7MxaM8kPFVhUnXkTsJcnPni5CgGTeI
	 BiuY/ap75Hr1npInVPJLJG4DGpZqtsVjH9verxvG3iZj4pH0jgA6mdPPwjK9LCt6nbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Bz/o3k6t";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B02C606A31D
	for <dm-devel@lists.linux.dev>; Sat, 12 Dec 2026 04:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B02C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Bz/o3k6t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797049001;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uk6+ohii0xF/FT+j7cM5qXAPn5DztuVTN/0xPLPZq/s=;
	b=Bz/o3k6tMJdcl9J69XQgZDTQ4RnSirx1UUf7Vn+hlLirW9pafmqtG1IqHrg74AFcq4k/mV
	mXpmeSc3xrKhGMqvXB5a3UeIZI8UNi/ZJkRe0Gogs08N7N2V2l2jDDqj7VVsCnUxbhDXet
	6gBK7uAvc1wC2mhysdTMmBiYO8TxivU=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-441-j78Ij5STPYuy8RM9inzl_w-1; Sat,
 12 Dec 2026 04:16:39 +0000
X-MC-Unique: j78Ij5STPYuy8RM9inzl_w-1
X-Mimecast-MFC-AGG-ID: j78Ij5STPYuy8RM9inzl_w_1797048998
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 216AA180044F;
	Sat, 12 Dec 2026 04:16:38 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B8294420;
	Sat, 12 Dec 2026 04:16:37 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6BC4Gato3429815
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 23:16:36 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6BC4Gapi3429800;
	Fri, 11 Dec 2026 23:16:36 -0500
Date: Fri, 11 Dec 2026 23:16:36 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Martin Wilck <martin.wilck@suse.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>,
        dm-devel@lists.linux.dev, Martin Wilck <mwilck@suse.com>
Subject: Re: [PATCH v4 2/5] libmultipath: unmangle WWIDs if necessary
Message-ID: <axzKpJ7TYZRtb0Mq@redhat.com>
References: <20261210225456.142668-1-mwilck@suse.com>
 <20261210225456.142668-3-mwilck@suse.com>
 <axyV8L5B16hypPFP@redhat.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <axyV8L5B16hypPFP@redhat.com>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: RE8NEmOfIMYmC4ngYer1Ww4AtXM4OUZmbNWLFJUHQmw_1797048998
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 11, 2026 at 07:31:45PM -0500, Benjamin Marzinski wrote:
> On Thu, Dec 10, 2026 at 11:54:52PM +0100, Martin Wilck wrote:
> > Recent vulnerability reports have modified the output of sg_inq for
> > the the WWID in the udev property ID_SERIAL of certain devices [1], for
> > cases in which the device-provided WWID contains characters that are not
> > allowed in device nodes, such as comma or semicolon.
> > 
> > This causes 2 problems for multipath-tools:
> > 
> > 1) The WWID is now different than before, and doesn't match existing
> > entries in /etc/multipath/wwids and /etc/multipath/bindings. This can
> > cause multipath maps not to be assembled at all, in particular if
> > "find_multipaths strict" is set multipath.conf, or alias mismatches.
> > 
> > 2) In certain situations, multipath or multipathd determine the WWID from
> > the map (DM_UUID) and not from the path. This happens e.g. when an "add"
> > uevent is recevied for a map that has no known paths, or when "multipath
> > -U" is run from udev rules. libdevmapper automatically "mangles" device
> > UUIDs when it creates maps in order to avoid issues with illegal characters
> > in device nodes or udev symlinks. When it reads the WWIDs back, it
> > "unmangles" these strings by default, meaning that a WWID that actually
> > contains a mangled sequence such as `\x2c` will be returned with this
> > sequence replaced by a comma [2]. This can cause mismatches between map and
> > path WWID, with the effect that multipath or multipathd fail and remove the
> > paths from the map. This happens for every path, making the map unusable.
> > 
> > Problem 2) could be fixed by explicitly requesting the unmangled
> > device-mapper UUID from device-mapper when gathering information about a
> > map. But this leaves problem 1). Asking libdevmapper not to mangle names
> > during device creation is another possibility, but it causes issues with
> > udev symlink names etc. elsewhere, which we should strictly avoid.
> > 
> > Instead, solve the issue by unmangling WWIDs in libmultipath. This comes
> > with another problem: in libmultipath, we don't know for sure whether or
> > not given WWID had been mangled by by udev or similar tools like scsi_id or
> > sg_inq. We just query the ID_SERIAL udev property, which is set by udev
> > rules from device properties, some of which (like T10 vendor ID and SCSI
> > name string) are mangled by udev, and some not (like NAA designators). Both
> > `uid_attribute` and the udev rules can be customized by users, aggravating
> > the problem. Unmangling a WWID that hadn't been mangled in the first place
> > causes other issues, and while highly unusual, it is not forbidden that
> > e.g. the physical model ID contain `\xHH` character sequences.
> > 
> > This patch therefore adopts a multi-stage approach, using heuristics to
> > figure out how to handle a given WWID. The following principles are important:
> > 
> > a) libdevmapper refuses WWIDs that contain both disallowed characters
> > (basically everthing except alphanumeric and a few special characters) and
> > "mangled" hex-sequences of the form '\xHH', which it would apply itself to
> > mangle such disallowed characters. This kind of "mixed" WWID needs to be
> > avoided.
> > 
> > b) libdevmapper mangles WWIDs by translating disallowed characters to
> > '\xHH' sequences when communicating with the kernel, and unmangles these
> > names again when it provides the data back to callers. This "round-trip"
> > must leave the WWID unchanged. If the WWID used by multipathd contains a
> > '\xHH' sequence, the "round-trip" will replace it by the unmangled
> > sequence, violating invariance and causing problem 2) above. Therefore
> > WWIDs containing '\xHH' must be avoided.
> > 
> > c) A change of mangling algorithm in udev (e.g. update of sg_inq to a
> > version including commit 2fe1452) can cause a different WWID to be
> > obtained from udev. That may cause problem 1) above. With a) and b)
> > ensured, multipathd should try to find a matching WWID.
> > 
> > d) SCSI name strings can be any valid UTF-8 string. In particular they can
> > include '\xHH' sequences natively, which can confuse the algorithm. This
> > should be handled as gracefully as possible.
> > 
> > This leads to the following algorithm:
> > 
> > 1. If the WWID contains a forbidden character, it can't be mangled by sg_inq,
> > use the original WWID. Unlike libdevmapper, non-ASCII UTF-8
> > characters (with bit 7 set) are not treated as forbidden. Rejecting these
> > characters would break the name-mangling of scsi_id.
> > 
> > 1a. (special case of 1.) if the WWID contains a sequence '\x..' where '\x'
> > is not followed by a valid 2-digit hex number, use the original (note: this
> > is a pathological case, the resulting WWID will be rejected by libdevmapper).
> > 
> > 1b. (special case of 1.) if it contains forbidden characters _and_ valid
> > '\xHH' sequences, it will be rejected by libdm. In this case, replace the
> > forbidden characters with '_', and use the unmangled WWID.
> > 
> > 2. If it doesn't contain a `\xHH` sequence, it isn't mangled, use original.
> > 
> > 3. If the unmangled WWID is known in the WWIDs file, use it.
> > 
> > 4. If the original WWID is known in the WWIDs file, use it.
> > 
> > 5. If in doubt, use the unmangled WWID (after 3. we know that it contains a
> > '\xHH' sequence).
> > 
> > IOW, option 5) is applied when a WWID is encountered that contains no
> > forbidden characters and at least one `\xHH` sequence, and which doesn't
> > appear in the WWIDs file in either unmangled or not-unmangled form. This
> > can still be wrong in unusual circumstances, but as the WWID appears
> > to be new, it shouldn't cause disruption as in case 2) above.
> > 
> > The unmangled WWID can contain characters which are not in udev's
> > whitelist. This patch again "mangles" only unprintable characters to `_`,
> > in order to avoid issues with symlink names. Whether or not that's correct
> > is debatable, but as it occurs before map creation, it's unlikely to cause
> > problems. In accordance with systemd code, multi-byte unicode (UTF-8)
> > characters are not mangled.
> > 
> > [1] sg3_utils commit 2fe1452 ("sg_inq: --export output conformance for SCSI
> > name string and ATA fields (github: PR #83); Apply udev-conforming
> > character encoding to VPD 0x83 designator type 8 (SCSI name string) and the
> > T10 vendor ID ATA subfield, matching the encoding already used by
> > designator types 0 and 1 since commit 4d770f1")
> > 
> > [2] See e.g. the documentation for the --manglename option in dmsetup(8).
> > 
> > Signed-off-by: Martin Wilck <mwilck@suse.com>
> > Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
> > ---
> >  libmultipath/discovery.c | 135 +++++++++++++++++++++++++++++++++++++--
> >  libmultipath/discovery.h |   1 +
> >  2 files changed, 132 insertions(+), 4 deletions(-)
> > 
> > diff --git a/libmultipath/discovery.c b/libmultipath/discovery.c
> > index 344da19..d09db25 100644
> > --- a/libmultipath/discovery.c
> > +++ b/libmultipath/discovery.c
> > @@ -37,6 +37,7 @@
> >  #include "print.h"
> >  #include "strbuf.h"
> >  #include "pgpolicies.h"
> > +#include "wwids.h"
> >  
> >  #define VPD_BUFLEN 4096
> >  
> > @@ -45,6 +46,133 @@ struct vpd_vendor_page vpd_vendor_pages[VPD_VP_ARRAY_SIZE] = {

[...]

> > +size_t maybe_unmangle_wwid(char new_wwid[WWID_SIZE], const char *wwid)
> > +{

[...]

> > +		} else {
> > +			if (keep_invalid) {
> > +				if (!invalid)
> > +					condlog(3, "%s: wwid \"%s\" contains illegal character '%02x'",
> > +						__func__, wwid, (unsigned char)*src);
> > +				invalid = true;
> > +			}
> > +			*dst = '_';
> 
> If keep_invalid is set, we shouldn't set *dst to '_', we should set it
> to *src, right?
> 
> -Ben
> 
> > +		}
> > +	}
> > +	/*
> > +	 * Special case: the WWID contains both invalid chars and \xHH
> > +	 * sequences.  This causes an error in libdm; maps with such WWIDs
> > +	 * can't be created.  Repeat, and this time replace the invalid
> > +	 * characters with '_'. This is similar to what scsi_id does.  We don't
> > +	 * do this the first time around because if we see no \xHH sequences,
> > +	 * just leaving invalid characters in place is the best strategy (libdm
> > +	 * will mangle them).
> > +	 */

I'm a little fuzzy on how we can have an invalid character. Wouldn't
these be mangled before they got to us. In your earlier version, our
whitelist was more restrictive that scsi_id's, so this could happen. But
can it now?

-Ben

