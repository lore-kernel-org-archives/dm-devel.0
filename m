Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939363;
	b=0yyjPdKNGjrJmcPFvOzOpaAuIZn5TdOactsyU/EZcvH3JxyI6zFkOYDygPfdi7D98lv5
	 VV4FZ0X+jUYyH68c6JE/XFbsZpKU0EnF9YIv8wBRt9YO67xS2FACXvnhN5OSXOM6EwBkV
	 wAQJL5q1Xj2Rg70aJfjkfCni6swmw1Zzi/Io5jk0tVj3XY+f0OrG4IAKvKXDdWWqNenf1
	 LyNpYLWPaT1tF3QO2t/MfceXiCCWDUBZk3mBNkwquKsZNx+l0bZ3Qq641EKU7zI1fb4Y0
	 yds2z1T25K0ejp6QAWXE0TBgPogeBGHNCACmk3yNnk1fJYTOk7TtyLKqWV6feDfpHyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939363;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=1Q36VOmi2bZYHIHK0ZEj8g+2tw4fvVfdLHixs8QG5NA=;
	b=SclVpmjPzvmXrZ6BrvF9t4Ra7bHvoZ8EYHxzWeoo4P62Q8M6Y+Tx5UEp0jN3r4vZxbkL
	 G6oRrtFzXeAee1awKqDbwevKxgRb/9EV5lt6RD2rIPb0IV7+K2zjoUEQaeH+1oBaiRT+j
	 sdZGfGoXbqFT0MRHC1xskm+vkNcBo5ZOs69Tj8+NOopzqr9nrZn9S7jfe1XSVTbPQ4848
	 97Rzaem6uP3LT50G9gamSfPmBb/A43/ooFUDCabMxtrrt4uTGfflazZpmINUd3TabCw5U
	 hc8VRcUBIDr+RL85xJXArbzMI5AKK5JLdh5O6HNN4IoqgUbL6Fy0S2VDY8SvYskQ3Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QMQ5nrR7;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B34B2606A31A
	for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 21:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B34B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QMQ5nrR7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796939361;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1Q36VOmi2bZYHIHK0ZEj8g+2tw4fvVfdLHixs8QG5NA=;
	b=QMQ5nrR7DK4dr05fCqpVQL+v+8kMZa75dYQKx93lmgbEMMNAHos0Dc0PQh6nSjaeWW2ewj
	8+vfYa25diLz/qelgzyprzcdsYC2ycsCO8cgb1OtOSqSe/XxXZ1BW3vL0I9+kR9VrH2+PX
	xDAN9nNrKWzjPakrGMoSChV3FYdKdC8=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-191-cxSCKYjYO2CEdSgYuuvFDg-1; Thu,
 10 Dec 2026 21:49:19 +0000
X-MC-Unique: cxSCKYjYO2CEdSgYuuvFDg-1
X-Mimecast-MFC-AGG-ID: cxSCKYjYO2CEdSgYuuvFDg_1796939358
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 308EC180044D;
	Thu, 10 Dec 2026 21:49:18 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DA2851800BFA;
	Thu, 10 Dec 2026 21:49:17 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6BALnGGl2014388
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:49:16 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6BALnGfC2014387;
	Thu, 10 Dec 2026 16:49:16 -0500
Date: Thu, 10 Dec 2026 16:49:16 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Martin Wilck <martin.wilck@suse.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>,
        device-mapper development <dm-devel@lists.linux.dev>
Subject: Re: [PATCH v2 3/4] multipathd: make cli_handlers take a wait_node
Message-ID: <axseXG06XqpcdHVU@redhat.com>
References: <20261202045918.224384-1-bmarzins@redhat.com>
 <20261202045918.224384-4-bmarzins@redhat.com>
 <179685033925.875024.1764676444962134599.b4-review@b4>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <179685033925.875024.1764676444962134599.b4-review@b4>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: TPAoqTAuT0LqmGDHikTBOVbE6x3BSwGWnKXUak1j8jQ_1796939358
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 09, 2026 at 10:05:39PM +0100, Martin Wilck wrote:
> > To enable client handler functions to add clients to wait lists, add
> > c->wait_node as a cli_handler argument.
> 
> wait_for_event() strictly needs to receive a &(struct client->wait_node) as
> first argument. Is there a reason why we don't use struct client as an
> opaque type in cli_handlers.c, and pass a (struct client *) to wait_for_event()?
> It would be somewhat more type-safe. What you did is also ok and follows
> a common kernel coding idiom, so just an idea.

But your method makes it easier to set c->error on wakeup, so I think
I'll do that.

-Ben

> 
> Regards
> Martin
> 
> -- 
> Martin Wilck <mwilck@suse.com>

