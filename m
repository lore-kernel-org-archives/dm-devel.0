Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746397;
	b=rZMlpsPLl7admqYQWA2LiLD45LrmHD2B3lCPVbG2lXfgGEWxOFbbcSN//Zpj722zMh2e
	 0JkI0M5XLOAzkrNyZxr8Bf85lNDgkpXL+T08Dh0hxHMV64wdvUNiDO41EIkIilpWevzWJ
	 gZFz8mSKXIcJaVQkMMLNdnwjgi53CvNm6Sel5Y4H/gKNIuESAvruN8qB1+HDuha91Ih4j
	 4eLN86O7QAK9juUreQMjRHPtDDH5WC4y//dJnG6eLN1gLqqMQIjyeHa1MWZz0R+Sz8CJo
	 6hXrk0y3M3SpZEL3MsSH6W5Rt1qidGzcc/Pdv4pvK9fZ6zkTLswOiZ87fSioXpkpeMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746397;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=Q0oUsARW4nYGD7Yw9TZEMo4DIpv9wi86biNK+G55W1c=;
	b=QiwWyTlGR24w09VQYYs1i90ERuuEnkS+iD7yx/sNzyCn3Myb4/WsuJdoM9k5DfqQLFtZ
	 ZAxNa92XmW3Z5gpjIf1+sGMWN7Agm6ae7dOCOwgLi7iB3syJRgfJa21WxSj1bUvqgTGAL
	 /tk/M4rEwYBD2wbTZIBLTX36/P/goVipJoExPCz53DBlviT4q8PUb0Q6GQiQC3mhyVquB
	 pe7GM9cUZYExD+YoukfgSzTyj3QQd/r9Fdoso4JZK+F8wNuXMKbSMdl/HN8fr/L9kp/oF
	 OSt6F6QetvS/8Ch/Itaotg7UOq6vX6K7P60nKc//2GuhePqi22Oq8+6AcPVu3fax2IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EWvKlpHU;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3985D606A32D
	for <dm-devel@lists.linux.dev>; Tue,  8 Dec 2026 16:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3985D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EWvKlpHU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796746397;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Q0oUsARW4nYGD7Yw9TZEMo4DIpv9wi86biNK+G55W1c=;
	b=EWvKlpHU9yABnTH+ozgVYTszMKBFrhzti2c2Vh4SakxTn0X/T76oec4Q2O+8WfFLPg6G2E
	k9OVFz1YgZLjmD5Nq6IOkucuuUYTpeOuH054ErQyCQteH8juaCenqoff0fO/4rBUMdsGK5
	YylpDwbXyFlRV3oib1pMdCKLHchmmD8=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-319-Vf8mrYdSOwyE2PRvBxOgKg-1; Tue,
 8 Dec 2026 16:13:10 +0000
X-MC-Unique: Vf8mrYdSOwyE2PRvBxOgKg-1
X-Mimecast-MFC-AGG-ID: Vf8mrYdSOwyE2PRvBxOgKg_1796746389
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 5944A196C991;
	Tue,  8 Dec 2026 16:13:09 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E7FD21805B32;
	Tue,  8 Dec 2026 16:13:08 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6B8GD7Px079103
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 8 Dec 2026 11:13:07 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6B8GD7QC079094;
	Tue, 8 Dec 2026 11:13:07 -0500
Date: Tue, 8 Dec 2026 11:13:07 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Martin Wilck <mwilck@suse.com>
Cc: mwilck@suse.de, Christophe Varoqui <christophe.varoqui@opensvc.com>,
        dm-devel@lists.linux.dev
Subject: Re: [PATCH v2 2/3] libmultipath: unmangle WWIDs if necessary
Message-ID: <axgsk1n2LtJL6GEz@redhat.com>
References: <20261006204530.993731-1-mwilck@suse.de>
 <20261006204530.993731-3-mwilck@suse.de>
 <axdY6M7MldfU5qkB@redhat.com>
 <d71b817e74c704ab626c529c25100d901d71d902.camel@suse.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <d71b817e74c704ab626c529c25100d901d71d902.camel@suse.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Zsdior_04uV82Gj8fL2RTGu58ndSN5X5OZD4Jjl1QxQ_1796746389
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Tue, Dec 08, 2026 at 03:02:42PM +0100, Martin Wilck wrote:
> On Mon, 2026-12-07 at 20:10 -0500, Benjamin Marzinski wrote:
> > On Tue, Oct 06, 2026 at 10:45:22PM +0200, mwilck@suse.de wrote:
> > > From: Martin Wilck <mwilck@suse.com>
> > > +			c = strtol(hex, NULL, 16);
> > > +			/* Allow non-ascii unicode, but avoid non-
> > > printable characters */
> > > +			*dst = (c & 0x80) || isprint(c) ? c : '_';
> > > +		} else {
> > > +			condlog(3, "%s: wwid \"%s\" contains
> > > illegal character '%02x'",
> > > +				__func__, wwid, (unsigned
> > > char)*src);
> > 
> > Red Hat uses scsi_id, which has a small issue here. It has always
> > mangled invalid characters to '_', but it doesn't mangle multibyte
> > utf-8
> > characters. This function works with it, but it will trigger a
> > warning
> > whenever a scsi_id returned wwid has an un-escaped multi-byte utf-8
> > character.
> > 
> > To make it accept wwids from either sg_inq or scsi_id, we could just
> > except (c & 0x80) characters in _is_whitelisted_char(), (trusting
> > scsi_id to validate the utf-8 characters). Alternatively we could
> > still
> > set "invalid = true" here, but only print the illegal character
> > message
> > if !(c & 0x80). But that would produce the odd effect that a scsi_id
> > returned wwid that contains a real \xHH sequence would get it
> > unmangled
> > by multipath if it came before any multi-byte utf-8 characters, but
> > not
> > after.
> 
> To the best of my knowledge, the two cases will both not be unmangled.
> I will add a test case in tests/wwid_unmangle.c to demonstrate it.
> And I will change the code not to print a warning at level 3 if a 
> character with bit 7 set is encountered.
> 
> Let me know if I am overlooking something.

Nope. Brain fart. The actual difference would be that a WWID with a \xHH
sequence would get unmangled, unless it also included an unmangled
multi-byte utf-8 character (possible with scsi_id, but not sg_inq).
Right? Or am I still think about this wrong?

-Ben

> 
> > > +			invalid = true;
> > > +			break;
> > > +		}
> > > +	}
> > > +
> > > +	/*
> > > +	 * 1. If we found an invalid character, it can't be
> > > mangled by udev,
> > > +	 *    use original WWID.
> > > +	 * 2. If we didn't found a `\xHH`, it isn't mangled, use
> > > original.
> > > +	 * 3. If the unmangled WWID is known, use it.
> > > +	 * 4. If the original WWID is known, use it.
> > > +	 * 5. If in doubt, use the unmangled WWID.
> > > +	 */
> > > +	if (invalid || !mangled ||
> > > +	    (check_wwids_file(buf, 0) && !check_wwids_file(wwid,
> > > 0))) {
> > > +		rc = strlcpy(new_wwid, wwid, WWID_SIZE);
> > > +		condlog(4, "%s: kept WWID \"%s\"", __func__,
> > > new_wwid);
> > > +	} else {
> > > +		*dst = '\0';
> > 
> > Don't we need to NULL terminate buf before we pass it to
> > check_wwids_file()?
> 
> Right, thanks.
> 
> Martin
> 
> 
> -- 
> Dr. Martin Wilck <mwilck@suse.com>
> SUSE Software Solutions Germany GmbH, Frankenstr. 146, 90461 Nürnberg,
> Germany
> Geschäftsführer: Stefan Gaiser, Jochen Jaser, Abhinav Puri (HRB
> 36809,AG Nürnberg)

