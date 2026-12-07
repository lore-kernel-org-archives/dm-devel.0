Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658338;
	b=kgfdpQTDK3aQwsbLTI2yvNDfVKqxF8Z5Y8esUwFOK2pDnFp+BiuDr9WoMvPdDxw87vn3
	 a9Q5z70nmhmkIaGG0aP/I5P4PetU0Bme3URzed3SWpm1EjEeBlhPmnpTntW11Z6zfdh+A
	 zjLjTNC+bONflh63t48fcO0WRr6F/A4jN7tens6OpvhUPo0xyGEcn4c1s6hIoWYFeMXSX
	 enWJl64H8lh+alzNU+zidkRl1QyquYPiQOu/q9MdG7HUvJEcI7p0N4BKdxNEqED5Xg090
	 84bixCvBOGZRliqwsXJ7LYi4nFEfaqk87k/H4Wovi7Ig8yBhLkOyyr6yTMb8KEcdYlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658338;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=KeHaKNnoyVMpee4iHQQRFGdVDQa0e6X/ImCQXVrJZi4=;
	b=fDwVhuddOF3a04cF/m95C0Y6psS0Hjs1Cz47D5mPM1wGWh1QipMnHahTfdy9Wrq6SgJH
	 3ptyiemhyMNYlnTddLSliqsWkWKEfzFIK1TIZkWqrqKKqumh+qBJJwihcMk6Vm0cC9woY
	 9WnGTVRGGokeVs1pB+565nFSFxmlEHZBzPcecJHhOw0DNep0JbyUXtgBmYQW2KS5mkRFx
	 LAEoIlT800SSA77Xk9DRWWpnM1pwIaRnh3JRvFiokSyCBk/YSz+cPr14ayynZibM2+z96
	 AFcEuX0R+H1/7xG8IbpYyVJktQgNJKbjBSNQm06jIW8R5vQ38O1lBV/y3feTu6M9flw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="atGgk9/B";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE2DE606A333
	for <dm-devel@lists.linux.dev>; Mon,  7 Dec 2026 15:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE2DE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=atGgk9/B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796658336;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KeHaKNnoyVMpee4iHQQRFGdVDQa0e6X/ImCQXVrJZi4=;
	b=atGgk9/BkssDFsCddpwa0eauVccExZnAWK085U4dlW+Maea1Cj19AbMS7BOWXp0EWdOux5
	a5a3vleNnPXorV5agXcaC+FB+vPETnQk+KFRFlppHc5nA6erYs+IvLb6UhFHW/gPzdc57f
	l9LWx3olEjzmuPSmA6ofPSjbltYKMeY=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-672-PdZVfCRfOGSFCGagksrv5A-1; Mon,
 7 Dec 2026 15:45:34 +0000
X-MC-Unique: PdZVfCRfOGSFCGagksrv5A-1
X-Mimecast-MFC-AGG-ID: PdZVfCRfOGSFCGagksrv5A_1796658333
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 920EA1944AAB;
	Mon,  7 Dec 2026 15:45:33 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 37E70354;
	Mon,  7 Dec 2026 15:45:33 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6B7FjVGw3600014
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 7 Dec 2026 10:45:32 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6B7FjU1H3599999;
	Mon, 7 Dec 2026 10:45:30 -0500
Date: Mon, 7 Dec 2026 10:45:30 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Martin Wilck <martin.wilck@suse.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>,
        device-mapper development <dm-devel@lists.linux.dev>
Subject: Re: [PATCH 2/4] multipathd: add infrastructure for uxlsnr waiting on
 events
Message-ID: <axbUmqsOlu5v_ULi@redhat.com>
References: <20261126052434.725762-1-bmarzins@redhat.com>
 <20261126052434.725762-3-bmarzins@redhat.com>
 <179569332052.310906.11503714620320054070.b4-review@b4>
 <aw2qaMZPG0gSeI8t@redhat.com>
 <80de57aadab3355a3003283e50234f8371358e49.camel@suse.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <80de57aadab3355a3003283e50234f8371358e49.camel@suse.com>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: K8GfRmeAQ-7XXqJWqcb4X4QyDq2CGMsP7am7QTuSeOA_1796658333
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 07, 2026 at 03:40:46PM +0100, Martin Wilck wrote:
> On Mon, 2026-11-30 at 11:55 -0500, Benjamin Marzinski wrote:
> > On Thu, Nov 26, 2026 at 12:42:00PM +0100, Martin Wilck wrote:
> > > > There are multiple things that can happen to multipathd and the
> > > > devices it tracks, that multipathd only finishes handling later.
> > > > User
> > > > programs may need to wait for these changes to complete before
> > > > continuing.
> > > > 
> > > > This commit add the architecture for waiting for events to occur.
> > > > A
> > > > future patch will add the ability to actually register these wait
> > > > events. uxlnsr clients waiting for events will put themselves on
> > > > a wait
> > > > list with wait_for_event(). If they exit early, they will take
> > > > themselves off with stop_waiting_for_event(). When the event
> > > > occurs, the
> > > > thread processing the event will call wakeup_event_waiter() to
> > > > remove
> > > > all clients from that wait list, and send a wakeup to the uslsnr
> > > > thread.
> > > > This works via an eventfd, using the same code as idle_fd
> > > > currently
> > > > does. Waiting clients check if their event has occured by
> > > > checking if
> > > > they are still on a wait list.
> > > > 
> > > > Signed-off-by: Benjamin Marzinski <bmarzins@redhat.com>
> > > > 

[...]

> > > > diff --git a/multipathd/uxlsnr.c b/multipathd/uxlsnr.c
> > > > index e92784e..0930691 100644
> > > > --- a/multipathd/uxlsnr.c
> > > > +++ b/multipathd/uxlsnr.c

[...]

> > > > +void wakeup_event_waiter(struct list_head *wait_list)
> > > > +{
> > > > +	bool have_waiter = false;
> > > > +
> > > > +	pthread_mutex_lock(&client_wait_lock);
> > > > +	while (list_pop(wait_list))
> > > > +		have_waiter = true;
> > > > +	pthread_mutex_unlock(&client_wait_lock);
> > > > +	if (have_waiter)
> > > > +		wakeup_listener(wait_fd);
> > > > +}
> > > 
> > > This function "wakes up" all waiters, even though the waiters may
> > > be waiting
> > > for different conditions to come true.
> > 
> > The way this is supposed to work is that there will be a list per
> > event
> > that a client could wait on. For removing paths, for instance, there
> > will be a new per-path list_head (well, basically. There is extra
> > issues
> > I want to deal with in the wait on addition and wait on remove code,
> > which I'm still working on). Multiple clients could be waiting for a
> > reconfigure or a device to get removed, and we want all of them
> > woken.
> > But there shouldn't be clients on a list who aren't waiting for that
> > specific event. 
> 
> So for every class of event, there will be a separate queue, and also a
> separate eventfd? I am fine with that.
> 

Only one eventfd. There shouldn't be many waiting clients, and the
client_wait_lock should only be under contention if another thread is
actively removing a client from its wait_list, so it seems fine to have
all outstanding waiters check whenever one is woken up.

-Ben 

