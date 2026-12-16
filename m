Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447305;
	b=COaPc1xunKgUo7MOJfNk9irxkSLGKUujkRLWE5cv+KS/mu25nul6MB7NVLbOg9nesxkx
	 7hwEIK4qvUgiJzZeGf/RjiOPdrfN6eJph+52sSKT9KsB1E5eg0XklSZmlUPZj1udMU9B9
	 Yu658Grlu2x7qwTTmmcCllRqT8Ll3mgJO4i84ErVHc1O92/PF1cvxwmPS2Qvv4GhOU1jF
	 rl5xLMWZG+en5ioO7lpkblvtIHq/R5lc3+uGC/Ny/kXY0QObYUa2DMs83jWfCdT2xtSrN
	 DEK3EMf7fCCodvBLvMajELiYClO5TzDjdC3wHaz2Ap6CagdzktPbh5hLnT8XX3EtQMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447305;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=1k+c1nxkmdfiZvzzK29+LHqGrcNDC9KqlTyjJshZFnk=;
	b=MFf643mU/5O1gBC97SpF7qcPj1o3NUxl0bosHOXKMZ3HqRPPVQzC+IGqkofGY9q0bQR7
	 TvzU4PQmS4N5ZJJSy/2JBPAaA9ZlMLmFMSdkf/5/mdfSgHKhRziKvtzk+t7GcBblGeymX
	 /Us5g3ADzwYpVzaIxS37Xys7CZCOl2gJNWFr+/qgnkMEFFTa4yyfpn2dZkTCEeW9U+uyq
	 00ZgjGHK78i2FIjAWB5N/t0Ecx5Ij4GSiJGvxFfw4yJbnsvNXBmNjnBaxbPnv6YWVnNpx
	 RBq3wz7nbMz1bqj0ejprVxiNHKPxWf9hK+ol+RgDCSl1QHx5QJFs7fmiFT9ZXdOvj1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bYFCO06i;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCFF6606A31D
	for <dm-devel@lists.linux.dev>; Wed, 16 Dec 2026 18:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCFF6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bYFCO06i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797447303;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1k+c1nxkmdfiZvzzK29+LHqGrcNDC9KqlTyjJshZFnk=;
	b=bYFCO06iLNuFVTkNBJkF7bd1+ZzmrabMiQg0KrwHOXCZ/NBIm5aIk9RziZBfANG/+Kluk2
	KNl1H3pHEJvI3cnXCfuOc2ViEohzoIBwYtSMhVC2iCxXQPWnkbacJTR5w0a1SY1azPJJ+w
	ekRTX89u5nwNBFY2sg+rdnVAwfgvOy8=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-128-OgfK24BMN-2eHd9TGgLVHw-1; Wed,
 16 Dec 2026 18:54:58 +0000
X-MC-Unique: OgfK24BMN-2eHd9TGgLVHw-1
X-Mimecast-MFC-AGG-ID: OgfK24BMN-2eHd9TGgLVHw_1797447297
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2382F1800471;
	Wed, 16 Dec 2026 18:54:57 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B5674195608D;
	Wed, 16 Dec 2026 18:54:56 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6BGIsthC962107
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 13:54:55 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6BGIsriD962074;
	Wed, 16 Dec 2026 13:54:53 -0500
Date: Wed, 16 Dec 2026 13:54:53 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Martin Wilck <mwilck@suse.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>,
        dm-devel@lists.linux.dev
Subject: Re: [PATCH v4 5/5] libmultipath: maybe_unmangle_wwid(): unmangle
 repeatedly
Message-ID: <ayLefWSrQgng6Y8H@redhat.com>
References: <20261210225456.142668-1-mwilck@suse.com>
 <20261210225456.142668-6-mwilck@suse.com>
 <axzT4way8-o3h9Dz@redhat.com>
 <936e688a8608b25af159771617382855629c9748.camel@suse.com>
 <ayAiDQT4LT-vn2KM@redhat.com>
 <c2e2ec01571ff0183af53228b2c3b6251daea110.camel@suse.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <c2e2ec01571ff0183af53228b2c3b6251daea110.camel@suse.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: EDuOX2UwBg9Fbo2f-q01yvORX6v-y4BhHelNYvnLNz4_1797447297
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Tue, Dec 15, 2026 at 11:24:30AM +0100, Martin Wilck wrote:
> On Mon, 2026-12-14 at 12:06 -0500, Benjamin Marzinski wrote:
> > On Mon, Dec 14, 2026 at 09:43:47AM +0100, Martin Wilck wrote:
> > > On Fri, 2026-12-11 at 23:56 -0500, Benjamin Marzinski wrote:
> > > > On Thu, Dec 10, 2026 at 11:54:55PM +0100, Martin Wilck wrote:
> > 
> > [...]
> > 
> > > > >  size_t maybe_unmangle_wwid(char new_wwid[WWID_SIZE], const
> > > > > char
> > > > > *wwid)
> > > > >  {
> > > > >  	char buf[WWID_SIZE], *dst;
> > > > > @@ -153,6 +177,20 @@ repeat:
> > > > >  	}
> > > > >  
> > > > >  	*dst = '\0';
> > > > > +
> > > > > +	/*
> > > > > +	 * The WWID may have been mangled more than once, e.g.
> > > > > if
> > > > > the device's
> > > > > +	 * WWID contained a \xHH sequence, which sg_inq
> > > > > mangles to
> > > > > \x5cxHH.
> > > > > +	 * Such sequences must be strictly avoided in WWIDs
> > > > > used
> > > > > by multipathd,
> > > > > +	 * because libdm mangling/unmangling will modify them,
> > > > > and
> > > > > because
> > > > > +	 * libdm rejects "\x5cx" right away. Therefore
> > > > > unmangle
> > > > > until no \xHH
> > > > > +	 * sequences are left. This terminates, because every
> > > > > pass
> > > > > shortens
> > > > > +	 * the string by at least 3 characters.
> > > > > +	 */
> > > > > +	if (!bad && !invalid && mangled)
> > > > > +		while (unmangle_in_place(buf) > 0)
> > > > > +			;
> > > > > +
> > > > 
> > > > If we do this, do we need to worry about this check above this,
> > > > where
> > > > we
> > > > retry to deal with a wwid with invalid and mangled characters?
> > > > Won't
> > > > all the
> > > > mangled characters be taken care of?
> > > 
> > > After running through the first loop with !keep_invalid, there
> > > should
> > > be no invalid characters left in the WWID string itself. But they
> > > can
> > > be "recreated" from '\xHH' sequences by the libdm "round-trip" when
> > > we
> > > create maps.
> > > 
> > > The unmangle_in_place loop is for the case where we still have
> > > '\xHH'
> > > sequences in the string. It can happen if the '\' itself was
> > > mangled.
> > > The test cases in wwid-mangle.c that are fixed by patch 5/5 are
> > > examples of such arguably weird "WWIDs".
> > 
> > My oversight was that if we don't set invalid to false when mangled
> > is
> > true, we always pick the unmodified wwid, which then would have both
> > invalid and mangled characters. 
> > 
> > Also should the unmangling code (both in mangle_in_place() and in
> > maybe_unmangle_wwid() itself) check _is_whitelisted_char() and set
> > the
> > character to '_' if it's not whitelisted, instead of just checking
> > that
> > it's printable with unmangled_char().
> 
> IMO, no. "not whitelisted" characters in the WWID that multipathd
> internally uses are not a problem per se. libdm will mangle them anyway
> when we communicate with its lower layers (which is not even strictly
> necessary, because the kernel accepts almost every character as a map
> name).
> 
> What we're discussing here are characters that have been previously
> mangled, usually by sg_inq after the late changes. As argued in the
> commit message, we can't keep any `\xHH' sequences in WWIDs because
> libdm's mangle/unmangle "round trip" will corrupt the WWID. Other
> characters, even unprintable ones, are only a problem when they are
> printed and fed into other software. This is nothing new and has
> happened before my patch set. I believe that this patch set actually
> improves matters and makes multipathd's behavior more consistent,
> especially for "pathological" WWIDs.
> 
> If you have examples for strings that the current code doesn't handle
> well, please let me know; I will add them to the set of test cases and
> try to figure out how to handle them better without breaking other
> cases. Otherwise I'd be grateful if we could come to an agreement on
> this patch set, and fix potential remaining issues later. I think that
> "sane" WWIDs are handled pretty well now, and that the remaining
> discussion is mostly about corner cases.

Makes sense. This is doesn't regress anything and improves many things.

Reviewed-by: Benjamin Marzinski <bmarzins@redhat.com>

> 
> Regards,
> Martin
> 
> -- 
> Dr. Martin Wilck <mwilck@suse.com>
> SUSE Software Solutions Germany GmbH, Frankenstr. 146, 90461 Nürnberg,
> Germany
> Geschäftsführer: Stefan Gaiser, Jochen Jaser, Abhinav Puri (HRB
> 36809,AG Nürnberg)

