Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753769;
	b=0UTxOv4HD0GdHki3A1pO6Tb68tuG9Elkt+Mv9Ob/5p31M+8SgHWMbjRe9Sv5LXjsHV7/
	 F9jxIv0zwXa4iF0Cg73gC+QE9z7ascNI4AxCtbkPd2KIUFQMRvIQZ10X1wAk6GQ7sgw6n
	 7mQ2XGQhDQmAHlOuCWmieiN8eFB9xOSuCoyMopc5LXMmIktSIQuTaUf7Z0l0Q4hYgHjJk
	 g+CFuJ+Fnc0dFDZK2gav+w1K+KeDbs2EM/SrH/FvBHnoXV1ikuab4L21AntADUd+Qck/1
	 1wXx5EDkhr3cYD1To5fruyr3RBaIjyrH66cwpOJ7MYHUDh8Yz7B4Bnt86EliD5Qn3Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753769;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=xm0zbjX8LEtn6aDZCxtxuhwiR/2foi6ri7dVSbvzgQk=;
	b=I8h8Pnj30B0SPZ6EozDSMcRGGY6B3Pu1AkzBNZGZxaUv9PzVu5o99LUg4nciK/D3wLai
	 6aUc6hjwpCDnVMikpu3OtD4YQl3lyhbbYa/V8FRA5TjDmp9uuYqKNIWtCGOp/W0tug+eS
	 2sbi5LFj3uW+p0zK+V6mb7tGpHLD7K8C1ZDzgFBzK50d1PTc4GmQqWHgwT6p3wS10f2Vl
	 h31YxY6EYupOiXCfgxlnPaU36QLcQVExsBZnebxVg1OoguV4/e72Zx0qXj/Nw6FupXPgc
	 fikkMiSurqD+mfAGmJQlW6l5xIGKPILSZuHT3d97WqbdicBIWvEdzC+jdm2GCAHm6Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IoCdd9EN;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D899606A31D
	for <dm-devel@lists.linux.dev>; Tue,  8 Dec 2026 18:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D899606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IoCdd9EN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796753768;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xm0zbjX8LEtn6aDZCxtxuhwiR/2foi6ri7dVSbvzgQk=;
	b=IoCdd9ENRkpN7hNZ2j8t5S6/3JEfI9KcYsHLlTIgtr99B7Be96EBiG47po42cU/JDBo8GT
	gy1dttzPu+6TJc7gndADDK1I7h3mH6DzxMuVeNCJd837ox4y6ODZqgqbUzZW5li2aRxPHh
	KPuLpfchwAGgA094TwKd+f6T9rPyfWQ=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-645-ERm4-c1tMCmQS_nwWXBCGw-1; Tue,
 8 Dec 2026 18:15:25 +0000
X-MC-Unique: ERm4-c1tMCmQS_nwWXBCGw-1
X-Mimecast-MFC-AGG-ID: ERm4-c1tMCmQS_nwWXBCGw_1796753711
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 15CCC195AF5B;
	Tue,  8 Dec 2026 18:15:10 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CD467195608B;
	Tue,  8 Dec 2026 18:15:09 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6B8IF8Bn139479
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 8 Dec 2026 13:15:08 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6B8IF8p5139478;
	Tue, 8 Dec 2026 13:15:08 -0500
Date: Tue, 8 Dec 2026 13:15:08 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Martin Wilck <mwilck@suse.com>
Cc: mwilck@suse.de, Christophe Varoqui <christophe.varoqui@opensvc.com>,
        dm-devel@lists.linux.dev
Subject: Re: [PATCH v2 2/3] libmultipath: unmangle WWIDs if necessary
Message-ID: <axhJLC9L9iEb87Pc@redhat.com>
References: <20261006204530.993731-1-mwilck@suse.de>
 <20261006204530.993731-3-mwilck@suse.de>
 <axdY6M7MldfU5qkB@redhat.com>
 <d71b817e74c704ab626c529c25100d901d71d902.camel@suse.com>
 <axgsk1n2LtJL6GEz@redhat.com>
 <dc599d37ee7df55b21ad8c503d2e19485ee58b09.camel@suse.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <dc599d37ee7df55b21ad8c503d2e19485ee58b09.camel@suse.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: OGOs0aBCz_LH9nLv1CyXB-JkvNi2ltNZtJArUQY63V8_1796753711
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Tue, Dec 08, 2026 at 06:33:09PM +0100, Martin Wilck wrote:
> On Tue, 2026-12-08 at 11:13 -0500, Benjamin Marzinski wrote:
> > On Tue, Dec 08, 2026 at 03:02:42PM +0100, Martin Wilck wrote:
> > > On Mon, 2026-12-07 at 20:10 -0500, Benjamin Marzinski wrote:
> > > > On Tue, Oct 06, 2026 at 10:45:22PM +0200, mwilck@suse.de wrote:
> > > > > From: Martin Wilck <mwilck@suse.com>
> > > > > +			c = strtol(hex, NULL, 16);
> > > > > +			/* Allow non-ascii unicode, but avoid
> > > > > non-
> > > > > printable characters */
> > > > > +			*dst = (c & 0x80) || isprint(c) ? c :
> > > > > '_';
> > > > > +		} else {
> > > > > +			condlog(3, "%s: wwid \"%s\" contains
> > > > > illegal character '%02x'",
> > > > > +				__func__, wwid, (unsigned
> > > > > char)*src);
> > > > 
> > > > Red Hat uses scsi_id, which has a small issue here. It has always
> > > > mangled invalid characters to '_', but it doesn't mangle
> > > > multibyte
> > > > utf-8
> > > > characters. This function works with it, but it will trigger a
> > > > warning
> > > > whenever a scsi_id returned wwid has an un-escaped multi-byte
> > > > utf-8
> > > > character.
> > > > 
> > > > To make it accept wwids from either sg_inq or scsi_id, we could
> > > > just
> > > > except (c & 0x80) characters in _is_whitelisted_char(), (trusting
> > > > scsi_id to validate the utf-8 characters). Alternatively we could
> > > > still
> > > > set "invalid = true" here, but only print the illegal character
> > > > message
> > > > if !(c & 0x80). But that would produce the odd effect that a
> > > > scsi_id
> > > > returned wwid that contains a real \xHH sequence would get it
> > > > unmangled
> > > > by multipath if it came before any multi-byte utf-8 characters,
> > > > but
> > > > not
> > > > after.
> > > 
> > > To the best of my knowledge, the two cases will both not be
> > > unmangled.
> > > I will add a test case in tests/wwid_unmangle.c to demonstrate it.
> > > And I will change the code not to print a warning at level 3 if a 
> > > character with bit 7 set is encountered.
> > > 
> > > Let me know if I am overlooking something.
> > 
> > Nope. Brain fart. The actual difference would be that a WWID with a
> > \xHH
> > sequence would get unmangled, unless it also included an unmangled
> > multi-byte utf-8 character (possible with scsi_id, but not sg_inq).
> > Right? Or am I still think about this wrong?
> 
> It's mind-boggling. I hope this table gets it right (orig: original
> string, udev: mangled after udev processing, mpath: unmangled by mpath,
> dm(device): device name mangled by libdm, dm(user): device name
> unmangled by libdm again):
> 
> | tool    | orig    | udev              | mpath   | dm(device)        | dm(user) |
> |---------+---------+--------------------+---------+--------------------+----------|
> | sg_inq  | X,Y;    | X\x2cY\x3b         | X,Y;    | X\x2cY\x3b         | X,Y;     |
> | scsi_id | X,Y;    | X\x2cY\x3b         | X,Y;    | X\x2cY\x3b         | X,Y;     |
> | sg_inq  | X→Y;    | X\xe2\x86\x92Y\x3b | X→Y;    | X\xe2\x86\x92Y\x3b | X→Y;     |
> | scsi_id | X→Y;    | X→Y\x3b            | X→Y\x3b | error              | error    |
> | sg_inq  | X,Y\x3b | X\x2cY\x3b         | X,Y;    | X\x2cY\x3b         | X,Y;     |
> | scsi_id | X,Y\x3b | X\x2cY\x3b         | X,Y;    | X\x2cY\x3b         | X,Y;     |
> | sg_inq  | X→Y\x3b | X\xe2\x86\x92Y\x3b | X→Y;    | X\xe2\x86\x92Y\x3b | X→Y;     |
> | scsi_id | X→Y\x3b | X→Y\x3b            | X→Y\x3b | error              | error    |
> 
> The problem is IMO that scsi_id (more precisely, udev) and device-
> mapper use different logic. device-mapper doesn't accept names that mix
> unicode (or any disallowed character) with \xHH sequences, at least
> with the default "--manglename auto" setting.
> 
> > # dmsetup rename vg-scratch 'X,Y\x3b'
> > The new name "X,Y\x3b" contains mixed mangled and unmangled characters or it's already mangled improperly.
> > Failed to mangle new device name "X,Y\x3b"
> > Command failed.
> 
> The behavior above is not a regression of multipath-tools, because with
> scsi_id, the error in libdm would have occured before as well.
> 
> The only way to make scsi_id work with "mixed" WWID strings like this
> would be to set DM_DEFAULT_NAME_MANGLING_MODE=none in the environment.
> Perhaps multipathd should also honour this environment variable and
> never attempt to unmangle anything if it is set, what do you think?

Doesn't my first suggestion, having _is_whitelisted_char() accept
characters with (c & 0x80) and trusting udev to only pass us valid utf-8
characters where that's true, work? We previously just accepted whatever
udev gave us with no modification. sg_inq will now not pass us a wwid
with an unmangled character where (c * 0x80) is true, so the sq_inq
lines from the table above look the same. With those utf-8 characters
treated as ordinary characters by _is_whitelisted_char(), multipath will
unmangle the \xHH sequences in wwids that contain both, so the "error"
scsi_id lines should match the sg_inq lines. Right? 

-Ben
 
> Regards
> Martin
> 
> -- 
> Dr. Martin Wilck <mwilck@suse.com>
> SUSE Software Solutions Germany GmbH, Frankenstr. 146, 90461 Nürnberg,
> Germany
> Geschäftsführer: Stefan Gaiser, Jochen Jaser, Abhinav Puri (HRB
> 36809,AG Nürnberg)

