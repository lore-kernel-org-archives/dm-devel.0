Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054168;
	b=idbqslszPm6kI8nyEpl5Vp8liB6KFOCra9OxAg4ya3TVanOtzCHzS0Y4MwqTRifC8mqs
	 4qzqZltuOTyH9OHPquAvDezsAc08/mZ++prvqEw/uqG6WKZhOkGSY/t/JWRLv8SjsH8nn
	 LT7/hBYcH8Opmw8NI4YUFp3qrpCczrF+B8YjlElVNhCMbL6Ig2U18JXbL8/Vbz9Q+kOpY
	 7lpqd3YlUEywgWUvmc7TWJL6FGUS8mF1+wfi0NwTbzMotfsRDbD9K+5Z+wvqvmWDwxVVS
	 wMojna2t8U5RTrvphNcee3GDj0TsFFcxEaB4sLAMGSUjAe8M7w+Vsu6ODWLzyMsyt5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054168;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=2kFKtj3WPx1XVxZinBZl/qSC6MomIUc2mCeBbCGGJMQ=;
	b=MrOdBydtQiEHm/H48wD0qYMbUK0TdOaCkOu5vgRVzBoZWaNCOQBFN6tykGinLjw2QSID
	 +9tdnxshpRXqNrxY20LApTC3iJbWtUvEDlrtNbL0otSU7Mw4V4Kyj0pnOMF1ALzlVg/0c
	 yLyZ5svmosxsLFmezpxj8H0X9/rt91lrbcdteaT6c1zmE/WnAmiuEkrTUq+tz8Jd/Ij1U
	 RiYNRYLhqgIWWrTIARIvqz23WUeQp9Qaf3xMjYI49Spo/qS2aO0+28o9fSDIQ7dKHn87n
	 VJSRW/H4aP2Fszomv0wpOT+PgB5etVbq4JH8JuMGNUbAKdi/bDp5FPSfqXp1sGngkmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Db+q1c0n;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17137606A329
	for <dm-devel@lists.linux.dev>; Mon, 30 Nov 2026 15:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17137606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Db+q1c0n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796054168;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2kFKtj3WPx1XVxZinBZl/qSC6MomIUc2mCeBbCGGJMQ=;
	b=Db+q1c0nw8z9BJ1MqaCX50HuPGeEnLdoSntWHvsnKpLgp863utCeHkUjYpCcXc+Kq55K+W
	I1siaawrozu6JJgwewKwFIEaunC9MkbFCyFh3IFQHxn+0UwRH8NZlLhEhAIJdeWL31kTEz
	0jEc57mA2UZlD1xB9wyjFZ9qCihzcAo=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-62-Jpr1s9WbPQqi70Ci-vHSRg-1; Mon,
 30 Nov 2026 15:56:02 +0000
X-MC-Unique: Jpr1s9WbPQqi70Ci-vHSRg-1
X-Mimecast-MFC-AGG-ID: Jpr1s9WbPQqi70Ci-vHSRg_1796054159
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 065D61944A8F;
	Mon, 30 Nov 2026 15:55:42 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 9F71D30002D7;
	Mon, 30 Nov 2026 15:55:41 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6AUFtexx3454806
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 10:55:40 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6AUFteFp3454805;
	Mon, 30 Nov 2026 10:55:40 -0500
Date: Mon, 30 Nov 2026 10:55:40 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Martin Wilck <mwilck@suse.com>
Cc: Xose Vazquez Perez <xose.vazquez@gmail.com>,
        Christophe Varoqui <christophe.varoqui@opensvc.com>,
        DM_DEVEL-ML <dm-devel@lists.linux.dev>
Subject: Re: [PATCH 5/7] multipath-tools: multipathc: print version string on
 startup
Message-ID: <aw2cfMcolZ6cAGyV@redhat.com>
References: <20261125102605.82009-1-xose.vazquez@gmail.com>
 <20261125102605.82009-6-xose.vazquez@gmail.com>
 <e187be141dc1e65cb643fc5ba77c4a1cff536f99.camel@suse.com>
 <206823f9-af78-4838-bd42-dd5e7b2c8093@gmail.com>
 <8b4ea279ac2533e66eccd31e49af8bdb9a79ccb9.camel@suse.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <8b4ea279ac2533e66eccd31e49af8bdb9a79ccb9.camel@suse.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: XmHzD0SQuz2Te2y0WPRcdKH7cFvTyyiPOvDTGP9qndA_1796054159
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Wed, Nov 25, 2026 at 06:23:01PM +0100, Martin Wilck wrote:
> On Wed, 2026-11-25 at 13:58 +0100, Xose Vazquez Perez wrote:
> > On 11/25/26 12:42 PM, Martin Wilck wrote:
> > 
> > > What for? I'd prefer multipathd not to be chatty, and I fail to see
> > > the
> > > benefit of this unsolicited output.
> > > 
> > > It would be nice to have a "show version" command that would print
> > > not
> > > only the multipath-tools version but also the versions of relevant
> > > other componenents (libdm, kernel dm, kernel mpath). But that's a
> > > different thing.
> > Since the "help" command isn't implemented either, even though it's
> > documented in the multipathc man page, this is a quick way to show
> > which version is running.
> 
> I don't want this startup message, sorry. multipathc may be used in
> scripts which I don't want to confuse with stderr output which will
> be pointless in 90% of cases.
> 
> Implementtation of "help" would of course be a welcome addition.

I agree with Martin on this.

Also technically, "help" does show all the commands like the man page
says (so does entering "hlep", or any other unrecognized keyword).

-Ben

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

