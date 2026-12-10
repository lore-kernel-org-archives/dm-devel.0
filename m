Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937542;
	b=gAHjUTFgyRA65XFjEeKNQO/pBDthiYhxbXw4MSiLR6QQvd8ueignJADImqMs/FY7hit3
	 m5QRf/IZUuei8oPYpMHo6YKqYZpCPcHmFJsgsg2iAENJzuU5qTygYo5nGDlqTgOa4r25W
	 USoao8pWw1Rl0rXADqekmGnpAIsIvHK3DrgVo3zG2RDV7HOxMsmTf9hWtnoNt40ZE+IiO
	 WnUyeSMPr25o4w2BXB7dtHkFDVIDCwSZewTT0bGwDBuFUFv3jDKysyOAlMFeZ5WvQIt5D
	 SAk6v8tLVytdNHC6exAC1pswCH9Hq0MWPY9w9tffmc97af5F+JaIndA4SJYkC1v6C2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937542;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=RVRGIySHN9ZUjWM+8KJ/OT5UxHu5PayWEySFSkF1SqY=;
	b=I5eouyH990jjTpQgulS3Pg76mYTCfqyeAU9X9QDzj9AVps2CifyxntkCivCKZAtsWSqv
	 Ac6VhqF3ZoA00d1ZURRT6/J/Ia2kKRab8MD9S/nscwc9AwRqsVsP8Kwbpw0+/VROAn637
	 7ZlB/NIUOs+UFT9z1/HNk+X8e0y2tETYynkRzqA75/I7HuHu5k4F9FngRckpA+YSPO0k/
	 34+tELobR8HIvBKeN1ywRdrdFhB5f3VPUdMlFMq2xyTEsh2j+Ap7gI7cbvprorAF6BW1k
	 r/9ANqkHoGcglenyHFoq1aZkGI4uBHvC4gQ8bp5WLgOIyVGs26qTmt4uUJTAjKkdOXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gNWTHRmL;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46974606A31D
	for <dm-devel@lists.linux.dev>; Thu, 10 Dec 2026 21:19:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46974606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gNWTHRmL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796937541;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=RVRGIySHN9ZUjWM+8KJ/OT5UxHu5PayWEySFSkF1SqY=;
	b=gNWTHRmL35V6xkLxS2Ow8KXA7uSUBOJjOc0ySZHLPc/nruDJ4LnhinWSkNv8bebJCfSRdg
	nE8G44SRrwX6CF0hMiOFSz0eJ0kWhuFFvGREQLzxVrjk++1p0SbHKbgk7rEeMt/ofZqpUY
	l+i4QnsbpBnhu1FCYo5enKb2uOfCzFk=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-643-hv6bOC61OIugIVob_Cbthw-1; Thu,
 10 Dec 2026 21:18:59 +0000
X-MC-Unique: hv6bOC61OIugIVob_Cbthw-1
X-Mimecast-MFC-AGG-ID: hv6bOC61OIugIVob_Cbthw_1796937538
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 041321800471;
	Thu, 10 Dec 2026 21:18:58 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 9B97D1956087;
	Thu, 10 Dec 2026 21:18:57 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6BALIu6Z1995710
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 16:18:56 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6BALIufw1995699;
	Thu, 10 Dec 2026 16:18:56 -0500
Date: Thu, 10 Dec 2026 16:18:55 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Martin Wilck <martin.wilck@suse.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>,
        device-mapper development <dm-devel@lists.linux.dev>
Subject: Re: [PATCH v2 2/4] multipathd: add infrastructure for uxlsnr waiting
 on events
Message-ID: <axsXP2jFfipXFa2x@redhat.com>
References: <20261202045918.224384-1-bmarzins@redhat.com>
 <20261202045918.224384-3-bmarzins@redhat.com>
 <179685033925.875024.14247704219031117364.b4-review@b4>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <179685033925.875024.14247704219031117364.b4-review@b4>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: cCBiZr2LpSPilKjZ0qOqyAKnnYzlZFbbDLoynuWbmFg_1796937538
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 09, 2026 at 10:05:39PM +0100, Martin Wilck wrote:
> > There are multiple things that can happen to multipathd and the
> > devices it tracks, that multipathd only finishes handling later. User
> > programs may need to wait for these changes to complete before
> > continuing.
> > 
> > This commit add the architecture for waiting for events to occur. A
> > future patch will add the ability to actually register these wait
> > events. uxlnsr clients waiting for events will put themselves on the
> > wait list for the specific event they are waiting for with
> > wait_for_event(). If they exit early, they will take themselves off
> > with stop_waiting_for_event(). When the event occurs, the thread
> > processing the event will call wakeup_event_waiter() to remove all
> > clients from that wait list, and send a wakeup to the uslsnr thread
> > telling it to check the event waiters. This works via an eventfd, using
> > the same code as idle_fd currently does. Waiting clients check if their
> > event has occured by checking if they are still on a wait list, via
> > finished_waiting().
> > 
> > Signed-off-by: Benjamin Marzinski <bmarzins@redhat.com>
> >
> > [...]
> > 
> > @@ -397,6 +427,54 @@ static void wakeup_idle_listener(void)
> >  	wakeup_listener(idle_fd);
> >  }
> >  
> > +/*
> > + * This function must only be called by the uxlsnr thread (usually by a
> > + * cli_hander) since c->is_waiting can only be accessed by the uxlsnr thread
> 
> Typo: "cli_hander".
> 
> 
> > [...]
> > 
> > @@ -549,8 +626,11 @@ static int client_state_machine(struct client *c, struct vectors *vecs,
> >  			check_for_locked_work(c);
> >  			pthread_cleanup_pop(1);
> >  			condlog(4, "%s: cli[%d] grabbed lock", __func__, c->fd);
> > -			set_client_state(c, CLT_SEND);
> > -			/* Wait for POLLOUT */
> > +			if (!c->error && c->is_waiting)
> 
> Do we need to call stop_waiting_for_event() if c->is_waiting and c->error?

Oops. Yeah. Otherwise we'd force the cli_handlers to run
wakeup_event_waiter() if they failed after adding the client to their
wait_list, which is both ugly and easy to overlook.

-Ben

> 
> Regards,
> Martin
> 
> -- 
> Martin Wilck <mwilck@suse.com>

