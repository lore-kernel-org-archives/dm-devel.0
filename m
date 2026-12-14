Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265400;
	b=qmFcBDsezOlmBeh6IYd5ZygcGqUuur0yi2LFJiRGTwk6gFfl2DwkaN/6y9Q/ghmOrSqS
	 vwlK36BkhRL7qy2Uwn6ZcPQzvQW1fVyNP07BVtGQKGApbvGg4+opBqm/ILi4TFpNQh6rn
	 77cQkYi3+P0UHcDaHq07wUdv4zdRlJBvFhZanxvC9f+49qgvV2vJbpm7X9SCmMe3t60BA
	 ry1H9/3w6KxJpDMjoNrEweT6RnaeAlHJMwzdeq5+u/utrZV0GWT4RXwhkUXW/JqEMLukE
	 vl/7f1WFBDbNOZTbx3HMDfchb/cnIThBFYH8u4rBPGX4PnbXQW9HKYMt60SgJnA7ekg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265400;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=nv94Sv+TuolX2eLxUQ3A+wHzOJrcGQMfDUuv+a4oruk=;
	b=qW/naKOAmZY1B8Fqu0ibemU8CCBqGk96xetKCUxgypkbkRccIBQ7WAXalx2gvCrtMyG8
	 QVeQJV+nXYluf4n+VrU6pVFVDYeZ/R/Qzd6Kgdt8+q6Cn4w6HBV5Xth8Wmbvvmew0SFi5
	 rRzz66Z+42XRPa+0QNQjbR0OkMvA2KcdKQMyk/DY/E2rArHbcACBJVtFg1iilQut3d59w
	 aXeqvgqjlcuRstHSOpMv3+gjBqICf5KqdPZUVhCd1KoMbsrdaqLA9oYz89KtBSaA2thVG
	 bmcGyXHcjMC1ZHBrixxUzlxp6OOeYV97lm65ccx7xcymZxiEPjH6YEhOlIMeTF5pvfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dKi20A7c;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC9DE606A329
	for <dm-devel@lists.linux.dev>; Mon, 14 Dec 2026 16:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC9DE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dKi20A7c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797265398;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nv94Sv+TuolX2eLxUQ3A+wHzOJrcGQMfDUuv+a4oruk=;
	b=dKi20A7c2NMoNq47RNf+ZltsAR8WzHS27NVZQ/X5pX2Bb9P2V6QCG86tS71xLukbXmkcEL
	hd2Jv7TGtcZ7OGvf5Zm1ha/flx3bbF0WfF6L5CMduG1jkvhUKbOouROOW/yHMJOVwzoYho
	NDAZTECrN95aqNFLqTIjtshna1djZz8=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-56-5QnEYRL5PiagRZiXaXtH-Q-1; Mon,
 14 Dec 2026 16:23:16 +0000
X-MC-Unique: 5QnEYRL5PiagRZiXaXtH-Q-1
X-Mimecast-MFC-AGG-ID: 5QnEYRL5PiagRZiXaXtH-Q_1797265395
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 92D4B19560B6;
	Mon, 14 Dec 2026 16:23:15 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 4E1E0420;
	Mon, 14 Dec 2026 16:23:15 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6BEGNEEH2288620
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 11:23:14 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6BEGNDqV2288605;
	Mon, 14 Dec 2026 11:23:13 -0500
Date: Mon, 14 Dec 2026 11:23:13 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Martin Wilck <mwilck@suse.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>,
        dm-devel@lists.linux.dev
Subject: Re: [PATCH v4 2/5] libmultipath: unmangle WWIDs if necessary
Message-ID: <ayAX8RLQTq80xysX@redhat.com>
References: <20261210225456.142668-1-mwilck@suse.com>
 <20261210225456.142668-3-mwilck@suse.com>
 <axyV8L5B16hypPFP@redhat.com>
 <00979c7838ee899325fa676dbda188958aebcc33.camel@suse.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <00979c7838ee899325fa676dbda188958aebcc33.camel@suse.com>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: cKW_D2QQWpsmocZb_I-tZAbBTCG3hQu5VqxbPY4HHrk_1797265395
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 09:33:12AM +0100, Martin Wilck wrote:
> On Fri, 2026-12-11 at 19:31 -0500, Benjamin Marzinski wrote:
> > On Thu, Dec 10, 2026 at 11:54:52PM +0100, Martin Wilck wrote:

[...]

> > > +repeat:
> > > +	for (src = wwid, dst = buf;
> > > +	     dst - buf < WWID_SIZE - 1 && *src;
> > > +	     src++, dst++) {
> > > +		/*clang-format on */
> > > +		int c;
> > > +
> > > +		if (_is_whitelisted_char(*src)) {
> > > +			*dst = *src;
> > > +			continue;
> > > +		}
> > > +		if (*src == '\\') {
> > > +			c = parse_mangle_seq(src, end);
> > > +			if (c == -1) {
> > > +				condlog(3, "%s: wwid \"%s\"
> > > contains invalid mangle sequence \"%s\"",
> > > +					__func__, wwid, src);
> > > +				bad = true;
> > > +				break;
> > > +			}
> > > +			mangled = true;
> > > +			/*
> > > +			 * Set src to the last character of
> > > '\xHH'. The src++
> > > +			 * in the loop above will move to the char
> > > after it.
> > > +			 */
> > > +			src += 3;
> > > +			*dst = unmangled_char(c);
> > > +		} else {
> > > +			if (keep_invalid) {
> > > +				if (!invalid)
> > > +					condlog(3, "%s: wwid
> > > \"%s\" contains illegal character '%02x'",
> > > +						__func__, wwid,
> > > (unsigned char)*src);
> > > +				invalid = true;
> > > +			}
> > > +			*dst = '_';
> > 
> > If keep_invalid is set, we shouldn't set *dst to '_', we should set
> > it
> > to *src, right?
> 
> It doesn't matter, because if invalid is true, we won't use the content
> of "buf". v3 and earlier had a `break` here. In v4 we keep running
> through the loop in order to see if there is also a '\xHH' sequence in
> the string. It's arguably confusing with a boolean called
> "keep_invalid". If you can think of a better name, let me know. My
> first attempt used the name "underscore" (with inverted meaning), but I
> didn't find that satisfactory, either.

O.k. Maybe I'm just being really slow here. But I'm actually not sure
why we need keep_invalid at all.

At the end of this loop, buf will be the same regardless of whether or
not keep_invalid is true. All non-whitelist, non-mangled characters will
be replaced with '_'. The only difference is that, if keep_invalid is
true and you encountered an invalid character, you will set invalid to
true.

If you also encountered a mangled sequence, you will have (invalid &&
mangled). In this case you will repeat the loop with keep_invalid set to
false. After the repeat, the contents of buf will remain the same, but
invalid will be false. Instead of looping, you could just set invalid to
false if mangled is true.

If I understand correctly, you do this because dm can't accept both an
invalid character and a mangled character, so even though your Rule 1
says to use the original WWID when you find an invalid character, you
can't if there's also a mangled character (unless the original WWID is
in the wwids file, which means that dm did accept it after-all).

Do I have this right? 

-Ben

> Regards
> Martin
> 
> ---
> SUSE Software Solutions Germany GmbH, Frankenstr. 146, 90461 Nürnberg,
> Germany
> Geschäftsführer: Stefan Gaiser, Jochen Jaser, Abhinav Puri (HRB
> 36809,AG Nürnberg)

