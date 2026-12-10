Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796940207;
	b=cVx3dB31vYq8WZjy5tHFHYKb5FmwfQrFj/igUpUGYObECem4XmzMzLw+FWQ0RrHywLRs
	 6iObeEy13vZlFN0UUjZvFhcAFR+3eVZigVgvntD6/KwWywC0S3VH1agL8HjRK1b5LR80h
	 Pd13uaHcRyk7CZtxcNII3RqryabMieKjg2lgrlIIXHM/oK+vLxeDaSEefL+2TjWvzXpa6
	 VwIjQXroTQB8LSWw/T4V21pM03+ZjUHCNXwYkMdVkSjMoQFbFa8Q46RNOZ2PqEf0E8Ptm
	 OHImSXwEgYGMLvHexgHah47zen5zmEabiVgFA2F76Ldlm/JO80w3E1FhqR+R3I4OYeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796940207;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=JXPPdBQ4ZI+ivJ7x3nHWUabNRq/hfO8wN6iyPAvzxk0=;
	b=fzBDLN1WLxaVAov3mqfqco4wAaTfgOgkgDMuZMbg1JPhDcmtGeLloJmy/M+bZuM342VO
	 K+MZH39BKEjnnet2OGH6R5mJcLix6rbk0om+ndME35BQxq3/DblqxI2ebl/J9cXOVD91o
	 lRvMGYfPLQJ5RaUw+M+Eg7k7FXeAa1IyReqcRFsDUVX3YF2ZxNUWxey1OdVfn1oDCFlc5
	 vYPUfFSMnPUxTkLxlQaF3dLr+LFuntIZqGYqh8uPl1yPV7R/Dcnwjs9I89kSKfP/PTxyt
	 0u2X6pvc4zQS6DVoyn4PfZwyfOMOMMlJyOXQ2U+Ar0Ukd5mMOekWYdTkW7Zl4yWSn2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iUCW89uy;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A70606A334
	for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 22:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66A70606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iUCW89uy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796940205;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JXPPdBQ4ZI+ivJ7x3nHWUabNRq/hfO8wN6iyPAvzxk0=;
	b=iUCW89uyp9LnmkaNIOtd+i2xr/lObDe1DFbNUjDJHibnLAUCK9goKqltgc2db/iBh7XN7D
	SpFSLYH4OLTdDlBayFHdnc60zNNsMg/nBz2mW8uHXWz5h1/ZodMNZtKvKMh+cWU/amQMJy
	/JcXD83g5y1/l7JKH73bu6x7iyitkJE=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-626-Kk_rhyEHO7OYhMHYUS2Asw-1; Thu,
 10 Dec 2026 22:03:18 +0000
X-MC-Unique: Kk_rhyEHO7OYhMHYUS2Asw-1
X-Mimecast-MFC-AGG-ID: Kk_rhyEHO7OYhMHYUS2Asw_1796940197
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 0A6C41955F75;
	Thu, 10 Dec 2026 22:03:11 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B0F491956086;
	Thu, 10 Dec 2026 22:03:10 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6BAM39002023009
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 17:03:09 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6BAM39nv2023008;
	Thu, 10 Dec 2026 17:03:09 -0500
Date: Thu, 10 Dec 2026 17:03:09 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Martin Wilck <martin.wilck@suse.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>,
        device-mapper development <dm-devel@lists.linux.dev>
Subject: Re: [PATCH v2 3/4] multipathd: make cli_handlers take a wait_node
Message-ID: <axshnTQ9JTJDXDia@redhat.com>
References: <20261202045918.224384-1-bmarzins@redhat.com>
 <20261202045918.224384-4-bmarzins@redhat.com>
 <179685033925.875024.1764676444962134599.b4-review@b4>
 <axseXG06XqpcdHVU@redhat.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <axseXG06XqpcdHVU@redhat.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: eZ4HsWWp6upbBZBGvGDSMlSEjVfgXkdxtnDYZxMHuCQ_1796940197
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 10, 2026 at 04:49:17PM -0500, Benjamin Marzinski wrote:
> On Wed, Dec 09, 2026 at 10:05:39PM +0100, Martin Wilck wrote:
> > > To enable client handler functions to add clients to wait lists, add
> > > c->wait_node as a cli_handler argument.
> > 
> > wait_for_event() strictly needs to receive a &(struct client->wait_node) as
> > first argument. Is there a reason why we don't use struct client as an
> > opaque type in cli_handlers.c, and pass a (struct client *) to wait_for_event()?
> > It would be somewhat more type-safe. What you did is also ok and follows
> > a common kernel coding idiom, so just an idea.
> 
> But your method makes it easier to set c->error on wakeup, so I think
> I'll do that.

Err, wasn't thinking. it doesn't actually help, We still only have the
wait_node at event completion, so we still have to cast back to the
client structure there.

Personally, I rather not pass opaque pointers around between different
parts of multipathd if there isn't an obvious benefit (for no real
reason other than personal preference), so I think I keep it as it is.

> 
> -Ben
> 
> > 
> > Regards
> > Martin
> > 
> > -- 
> > Martin Wilck <mwilck@suse.com>

