Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668818;
	b=3fb60RLcFnETLsUHhH6VFitQOxLTzZV07c5Fu8VZmrT0WXweH1XE3CZeL7q++5h/vEnC
	 v70dHdZZBaxBV7oD3bjUsVJMV5Sz9vSO9KJlNhCjGpKFoA25GMZc2gaaoDiyRS0U1gUIA
	 7KlmQrENmtQJ7Vac+oUptC4+h6vO1rmV8T1uHLfyVsZDnCidw8zVJMtj11CTvT/ZsYFDg
	 oFLV38FDGWVA/vtsNWa9t4qXktsBYrXVJVY2/FKMDUtN/q0X2XwGy3TvkxNPZRLgKJ50+
	 lr8c3DjRBFq5qho4IqpvWf0EExDF4VGdo+1pu3s1BLnG+18tq6nMf3+7Yo70swEa19g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668818;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=OGXYLiNgX5ZK31Zl+Har5r8vwjTxJjgm+QclZ5Rvltk=;
	b=H6GPzZGouWUU01UwiPkg3uace247dFLfSOm+JDEC2FfFFLpQ1sXIzT3zpaMHeu10r5ZR
	 pITLP65OZgfQUoh5O/mbmhjnFa3MD8KhjOLdm3K35CGUcqiZxaCnn1qIEHqdk5SkkcOR0
	 ykJJ011y8cUYAx0rNwAFq6gaaclWb+Jsd6aOwYn37kHphK2+M/S8+mSFKVD77uYKkE0JJ
	 ngxeM5FeDmW5eMbWeV63LWnqHpO4mOTi4YJtCHX9Gs8d1eZR+NrhWJTHccJtEeVfxNjKa
	 r7CWqgw1htAlU6MEG4LWUJM6bX9OOeDC34XQQ0dOaRMz+LIG0p1HL6OwgArHlVOm3Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TQ+qusW0;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA29D606A335
	for <dm-devel@lists.linux.dev>; Mon,  7 Dec 2026 18:40:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA29D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TQ+qusW0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796668818;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OGXYLiNgX5ZK31Zl+Har5r8vwjTxJjgm+QclZ5Rvltk=;
	b=TQ+qusW0XxixQk0Oynq0vqUe9t1vzFMcY8sbhtEHUtJ6cKBkRBeK4mq6j3W+jIay6My4Gy
	7nz3RvTIu6ceXtJViSu/MnEuSfZ2tDPtefs7/Y/qcH4jI0GakRlWDkTfAqkrngrIZ6jRuh
	79rIeOgepga8ifU3SPm4UYhIrbV+nOU=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-647--fOo8lhxOvCxITPgGsFYdw-1; Mon,
 7 Dec 2026 18:40:15 +0000
X-MC-Unique: -fOo8lhxOvCxITPgGsFYdw-1
X-Mimecast-MFC-AGG-ID: -fOo8lhxOvCxITPgGsFYdw_1796668814
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D2DB51805A1D;
	Mon,  7 Dec 2026 18:40:13 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 7238A1955DA1;
	Mon,  7 Dec 2026 18:40:13 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6B7IeCQ73674959
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 7 Dec 2026 13:40:12 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6B7IeBqX3674951;
	Mon, 7 Dec 2026 13:40:11 -0500
Date: Mon, 7 Dec 2026 13:40:11 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Martin Wilck <martin.wilck@suse.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>,
        device-mapper development <dm-devel@lists.linux.dev>
Subject: Re: [PATCH 2/4] multipathd: add infrastructure for uxlsnr waiting on
 events
Message-ID: <axb9i2hVdaAN5aOc@redhat.com>
References: <20261126052434.725762-1-bmarzins@redhat.com>
 <20261126052434.725762-3-bmarzins@redhat.com>
 <179569332052.310906.11503714620320054070.b4-review@b4>
 <aw2qaMZPG0gSeI8t@redhat.com>
 <80de57aadab3355a3003283e50234f8371358e49.camel@suse.com>
 <axbUmqsOlu5v_ULi@redhat.com>
 <80917bf45031fc270d1c7576c1864ef2b93435a8.camel@suse.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <80917bf45031fc270d1c7576c1864ef2b93435a8.camel@suse.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: E1cdl3cnO0ISgyjLmFAa-lLR4QwtI2b96WLX4drhlto_1796668814
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Mon, Dec 07, 2026 at 05:49:28PM +0100, Martin Wilck wrote:
> On Mon, 2026-12-07 at 10:45 -0500, Benjamin Marzinski wrote:
> > On Mon, Dec 07, 2026 at 03:40:46PM +0100, Martin Wilck wrote:
> > > On Mon, 2026-11-30 at 11:55 -0500, Benjamin Marzinski wrote:
> > > > On Thu, Nov 26, 2026 at 12:42:00PM +0100, Martin Wilck wrote:
> > > > > > There are multiple things that can happen to multipathd and
> > > > > > the
> > > > > > devices it tracks, that multipathd only finishes handling
> > > > > > later.
> > > > > > User
> > > > > > programs may need to wait for these changes to complete
> > > > > > before
> > > > > > continuing.
> > > > > > 
> > > > > > This commit add the architecture for waiting for events to
> > > > > > occur.
> > > > > > A
> > > > > > future patch will add the ability to actually register these
> > > > > > wait
> > > > > > events. uxlnsr clients waiting for events will put themselves
> > > > > > on
> > > > > > a wait
> > > > > > list with wait_for_event(). If they exit early, they will
> > > > > > take
> > > > > > themselves off with stop_waiting_for_event(). When the event
> > > > > > occurs, the
> > > > > > thread processing the event will call wakeup_event_waiter()
> > > > > > to
> > > > > > remove
> > > > > > all clients from that wait list, and send a wakeup to the
> > > > > > uslsnr
> > > > > > thread.
> > > > > > This works via an eventfd, using the same code as idle_fd
> > > > > > currently
> > > > > > does. Waiting clients check if their event has occured by
> > > > > > checking if
> > > > > > they are still on a wait list.
> > > > > > 
> > > > > > Signed-off-by: Benjamin Marzinski <bmarzins@redhat.com>
> > > > > > 
> > 
> > [...]
> > 
> > > > > > diff --git a/multipathd/uxlsnr.c b/multipathd/uxlsnr.c
> > > > > > index e92784e..0930691 100644
> > > > > > --- a/multipathd/uxlsnr.c
> > > > > > +++ b/multipathd/uxlsnr.c
> > 
> > [...]
> > 
> > > > > > +void wakeup_event_waiter(struct list_head *wait_list)
> > > > > > +{
> > > > > > +	bool have_waiter = false;
> > > > > > +
> > > > > > +	pthread_mutex_lock(&client_wait_lock);
> > > > > > +	while (list_pop(wait_list))
> > > > > > +		have_waiter = true;
> > > > > > +	pthread_mutex_unlock(&client_wait_lock);
> > > > > > +	if (have_waiter)
> > > > > > +		wakeup_listener(wait_fd);
> > > > > > +}
> > > > > 
> > > > > This function "wakes up" all waiters, even though the waiters
> > > > > may
> > > > > be waiting
> > > > > for different conditions to come true.
> > > > 
> > > > The way this is supposed to work is that there will be a list per
> > > > event
> > > > that a client could wait on. For removing paths, for instance,
> > > > there
> > > > will be a new per-path list_head (well, basically. There is extra
> > > > issues
> > > > I want to deal with in the wait on addition and wait on remove
> > > > code,
> > > > which I'm still working on). Multiple clients could be waiting
> > > > for a
> > > > reconfigure or a device to get removed, and we want all of them
> > > > woken.
> > > > But there shouldn't be clients on a list who aren't waiting for
> > > > that
> > > > specific event. 
> > > 
> > > So for every class of event, there will be a separate queue, and
> > > also a
> > > separate eventfd? I am fine with that.
> > > 
> > 
> > Only one eventfd. There shouldn't be many waiting clients, and the
> > client_wait_lock should only be under contention if another thread is
> > actively removing a client from its wait_list, so it seems fine to
> > have
> > all outstanding waiters check whenever one is woken up.
> 
> Sorry for being slow. I am not getting the concept yet. 
> 
> With just one eventfd and multiple wait queues, you have to wake up all
> waiters on all queues if any event arrives, no? But usually only the
> event for one of the queues will have arrived, and AFAICS we currently
> have no mechanism for the waiters to decide whether the specific event
> they were waiting for has arrived. So even if multiple waiters on one
> queue are waiting for just the current event, the waiters on other
> queues will have been woken up prematurely.

The waiters for the other events will still be on their wait_lists when
uxlsnr checks the waiting clients. client_state_machine() calls
finished_waiting() to see if a client has actually had its event
completed. That checks if c->wait_node is on a wait_list. If it's not,
then the event has occured, and the client is done waiting. The threads
doing the waited-for work (for instance, a reonfigure) call
wakeup_event_waiter() when they finish it. wakeup_event_waiter() removes
all waiters from the list for the event that completed, and then
triggers the eventfd.

In my v2 code, if you add a sleep to the reconfigure, you can easily run
a second "reconfigure wait" command while the reconfigure triggered by
an earlier "reconfigure wait" is happening. After the current
reconfigure completes, the first waiter gets woken up. The second one
does not because it's not on the wait_list that just got woken up. It
gets worken after the reconfigure that it triggered completes.

-Ben

> Thanks,
> Martin
> 
> -- 
> Dr. Martin Wilck <mwilck@suse.com>
> SUSE Software Solutions Germany GmbH, Frankenstr. 146, 90461 Nürnberg,
> Germany
> Geschäftsführer: Stefan Gaiser, Jochen Jaser, Abhinav Puri (HRB
> 36809,AG Nürnberg)

