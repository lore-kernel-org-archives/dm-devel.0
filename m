Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024604;
	b=Dc1I4xw1W6RlF/wqpxr0F8bRrQIfX3zCCAic4edKzT8w6yvmfZa1Q4S6b0r+1x4232h+
	 imtuvrTEx1GU5xfdFZu1c2tEMi1eGI97Z6mjF2VWqCro3m6kuMacNI6UNXQgk2CkR/r7O
	 tZBV0w/rrfkmHBSyAIc2ENmJSlU6Nk5LK2O936h5sB5BWRkrb2qTWMgSkIGyCZ+USjf6t
	 qJ77qpUrKXFNjuQh2Ky6tVGWs4iW6s/JYOOL6c0ZrEBbhlcuJBo8QFmLDHH/bc4wQkA9c
	 FaaLBNL1VsMmTySDFGQsbEwp/Gr1JIBO38kcePx0M5UPv97izqvvpTDmvWwdgaaUc1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024604;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=QCNGskVaQSjxUp2KzKTCosN8AywnpR97VeZpJK8HSjk=;
	b=5mOyGfJ3KIu1+svN7NV1ef7F09F2O4BKdZGO/TVclDga7bNAP5TahH6HHBpmFRu0iae0
	 AXSO7kGi5m3qi6o6owi9a08hJ8z7rIwD7paoe1jwCWxSQoapozEkX+mtiCyKqsBHW6dBQ
	 lQthxMrnlncydQbxZiCEyqNrL7yafVo79li/RZ5Og+h88ItjdMdeMohXpqZlvXCWGMBxm
	 2jT7d6GxRf1qH85L+NpxU2kP4Wltv0sI97t8ExkjOZIJOMSC/+1Q0xKDiLUnoZxfOFUOn
	 etUpWIXWgzieAP7D+QhZ3RDctUXjLFOHCc7Yy153pEWcxXuVjGJO23nEjFFlrdJepPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DcBuScUO;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41519606A32F
	for <dm-devel@lists.linux.dev>; Fri, 11 Dec 2026 21:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41519606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DcBuScUO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797024602;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=QCNGskVaQSjxUp2KzKTCosN8AywnpR97VeZpJK8HSjk=;
	b=DcBuScUODbPRxbVbHYYKi9JqfrdD+FUzdUJthL51ndq9z9uV3RkDiqAM6s/RhgXbS8nEQI
	HiEUkEIa6lsV39ZQhGOg/HSX+XcEynez01MVag3/LZwVftPczgTFrWsxj24EpZ7S/UFRNT
	1LxwBRzZKqCwHvd3ECbHvp6MZNwDuSk=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-518-DOa82mX7MJyzC0y5nNY6cg-1; Fri,
 11 Dec 2026 21:29:59 +0000
X-MC-Unique: DOa82mX7MJyzC0y5nNY6cg-1
X-Mimecast-MFC-AGG-ID: DOa82mX7MJyzC0y5nNY6cg_1797024598
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 672B8195608B;
	Fri, 11 Dec 2026 21:29:58 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 04109428;
	Fri, 11 Dec 2026 21:29:57 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6BBLTuQ63085124
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 16:29:56 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6BBLTu513085123;
	Fri, 11 Dec 2026 16:29:56 -0500
Date: Fri, 11 Dec 2026 16:29:56 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Martin Wilck <martin.wilck@suse.com>
Cc: Brian Bunker <brian@purestorage.com>, dm-devel@lists.linux.dev,
        Martin Wilck <mwilck@suse.com>,
        Christophe Varoqui <christophe.varoqui@opensvc.com>
Subject: Re: [PATCH v6 1/1] multipathd: recheck WWIDs of re-added paths with
 the device
Message-ID: <axxrVD7gocZvM-bg@redhat.com>
References: <20261209223621.78026-2-brian@purestorage.com>
 <179701111891.19739.17527202704524177621.b4-review@b4>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <179701111891.19739.17527202704524177621.b4-review@b4>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: KFsAY7gaGhUUE2WoNHkN9VlfvsjUoc4EUSqeH8slCjc_1797024598
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 11, 2026 at 06:45:18PM +0100, Martin Wilck wrote:
> > multipathd takes a path's WWID from udev. When a change uevent reports
> > a different WWID, uev_update_path() removes the path from its map and
> > re-adds it through uev_add_path(), which places it in whatever map owns
> > the new WWID. The removal can block for seconds while the map is
> > suspended, so by the time the path is re-added, the WWID in the uevent
> > may no longer be what the device reports. If it is wrong, the path goes
> > into the map of a different LUN and I/O for one LUN is silently sent to
> > another.
> > 
> > If recheck_wwid is set, confirm the WWID with the
> > device over SG_IO before such a re-add puts the path into a map, as
> > recheck_wwid already does when a failed path comes back. If the device
> > doesn't confirm it, or its WWID can't be read, leave the path out of
> > the map: orphan it, clear its WWID and mark it INIT_MISSING_UDEV, so
> > the checker retriggers udev after retrigger_delay and the path is
> > re-added from fresh data. If the path state is still pending, don't
> > wait for it: leave the path out and set add_when_online, so the checker
> > checks the WWID and adds the path once it is up. A path that is down is
> > checked by recheck_wwid once it comes up.
> > 
> > To tell these re-adds from ordinary adds, turn the need_do_map argument
> > of uev_add_path() and ev_add_path() into a set of enum add_path_flags:
> > ADD_PATH_LOAD_MAP, as before, and the new ADD_PATH_CHECK_WWID. The
> > latter is passed only for the re-add at the end of uev_update_path()
> > after udev reported a changed WWID. The re-add after a udev retrigger,
> > and ordinary adds, are unchanged, so udev data obtained by a retrigger
> > is trusted.
> > 
> > Split check_path_wwid() out of check_path_wwid_change() so that a
> > failure to read the device's WWID can be told apart from a match.
> > check_path_wwid_change() still returns true only on a mismatch.
> > 
> > Document the new case under recheck_wwid in multipath.conf(5).
> > 
> > Signed-off-by: Brian Bunker <brian@purestorage.com>
> > ---
> >  multipath/multipath.conf.5.in |  8 ++--
> >  multipathd/cli_handlers.c     |  2 +-
> >  multipathd/main.c             | 82 +++++++++++++++++++++++++++--------
> >  multipathd/main.h             | 13 +++++-
> >  4 files changed, 83 insertions(+), 22 deletions(-)
> >
> > diff --git a/multipath/multipath.conf.5.in b/multipath/multipath.conf.5.in
> > index a577dfc..52a7aa1 100644
> > --- a/multipath/multipath.conf.5.in
> > +++ b/multipath/multipath.conf.5.in
> > @@ -1382,9 +1382,11 @@ The default is: \fB\(dqNONE\(dq\fR
> >  If set to \fIyes\fR, when a failed path is restored, its wwid is rechecked. If
> >  the wwid has changed, the path is removed from the current multipath device,
> >  and re-added as a new path. Multipathd will also recheck a path's wwid if it is
> > -manually re-added. This option only works for SCSI devices that are configured
> > -to use the default uid_attribute, \fIID_SERIAL\fR, or sysfs for getting their
> > -wwid.
> > +manually re-added, and before re-adding a path whose wwid udev reported as
> > +changed. If the path isn't up yet, it is added once it comes up. If the
> > +device doesn't confirm the new wwid, or its wwid can't be read, the path is
> > +left out of the multipath device and udev is asked to report its wwid again. This option only works for SCSI devices that are configured to use
> 
> over-long line.
> 
> > +the default uid_attribute, \fIID_SERIAL\fR, or sysfs for getting their wwid.
> >  .RS
> >  .TP
> >  The default is: \fBno\fR
> > diff --git a/multipathd/cli_handlers.c b/multipathd/cli_handlers.c
> > index f5a13c4..4b28917 100644
> > --- a/multipathd/cli_handlers.c
> > +++ b/multipathd/cli_handlers.c
> > @@ -673,7 +673,7 @@ cli_add_path (void *v, struct strbuf *reply, void *data)
> >  			return 1;
> >  		}
> >  	}
> > -	return ev_add_path(pp, vecs, 1);
> > +	return ev_add_path(pp, vecs, ADD_PATH_LOAD_MAP);
> >  blacklisted:
> >  	append_strbuf_str(reply, "blacklisted\n");
> >  	condlog(2, "%s: path blacklisted", param);
> > diff --git a/multipathd/main.c b/multipathd/main.c
> > index 9bce4d6..07489ea 100644
> > --- a/multipathd/main.c
> > +++ b/multipathd/main.c
> > [...]
> > @@ -1297,8 +1311,7 @@ sysfs_get_ro (struct path *pp)
> >   * 0: added
> >   * 1: error
> >   */
> > -int
> > -ev_add_path (struct path * pp, struct vectors * vecs, int need_do_map)
> > +int ev_add_path(struct path *pp, struct vectors *vecs, unsigned int flags)
> >  {
> >  	struct multipath * mpp;
> >  	char *params __attribute__((cleanup(cleanup_charp))) = NULL;
> > @@ -1315,6 +1328,39 @@ ev_add_path (struct path * pp, struct vectors * vecs, int need_do_map)
> >  		condlog(0, "%s: failed to get path uid", pp->dev);
> >  		goto fail; /* leave path added to pathvec */
> >  	}
> > +	/*
> > +	 * This path is being re-added because udev reported a different WWID
> > +	 * than it had before. The uevent may have been queued long before we
> > +	 * got here, and adding a path to the map of a different LUN corrupts
> > +	 * data. If recheck_wwid is set, confirm the WWID with the device
> > +	 * first. If the device doesn't confirm it, or it can't be read, leave
> > +	 * the path out and let the checker retrigger udev to get a fresh
> > +	 * WWID. If the path state isn't known yet, don't wait for it: leave
> > +	 * the path out and let the checker add it once it is up, after it has
> > +	 * checked the WWID. A path that is down is checked by recheck_wwid
> > +	 * when it comes up.
> > +	 */
> > +	if ((flags & ADD_PATH_CHECK_WWID) && pp->recheck_wwid == RECHECK_WWID_ON) {
> > +		if (pp->state == PATH_PENDING) {
> > +			condlog(3, "%s: path state pending, adding path when online",
> > +				pp->dev);
> > +			pp->add_when_online = true;
> > +			return 0;
> > +		}
> 
> Thanks for taking care of my remark. I may have led you into the wrong direction,
> though; sorry about that. This alone is not sufficient and possibly even
> dangerous. If adopt_paths() is called in any other code path, for example if
> an uevent for another path with the same WWID arrives, the path will be
> happily added to a map using the WWID that we don't trust, which is exactly
> what we wanted to avoid.
> 
> I think we've basically two options here.
> 
> 1. treat this path as uninitialized: clear pp->wwid and set pp->initialized = INIT_MISSING_UDEV,
> pp->tick = retrigger_delay. This would avoid the path being falsely assigned to
> a map. The obvious question then is whether we can trust the udev-provided
> WWID the next time around (we will after resetting pp->wwid). 
> 
> 2. attempt the WWID double-check even in PATH_PENDING state: that might be
> worth trying. You'll know better than me, but it might be possible to run a
> VPD INQUIRY on a LUN if the LUN is not ready for I/O yet; after all the LUN
> itself doesn't need to handle the INQUIRY. This won't work if the storage
> server is completely offline or the fabric is broken, of course. But we're
> already treating a corner case, we shouldn't be over-zealous.
> 
> A 3rd option would be to introduce another path flag that would avoid adding
> the path to a map until the path is fully up and the WWID can be
> double-checked safely. But IMO that's too much complexity.

I've got two more options:

4. Can't we just do nothing for PATH_PENDING paths, like in the v5
version. recheck_wwid means that the path will get rechecked when it
comes up, just like paths that are down, and new paths start with
pp->tick = 1 so it will get checked the next round. The path, was
already removed from the multipath device it was in. I don't see a
particular rush to move it to another device.

5. This is a bigger change that I've been thinking about due to a recent
customer issue. A LUN was getting remapped. The customer correctly shut
down the multipath device and removed the path devices from the system.
But before the LUN was unmapped, a rescan happened and brought
everything back again. When the LUN was remapped, multipathd got a
uevent and saw the new WWID but the old size. Now this is almost
definitely a Red Hat issue caused by using scsi_id to get the WWID (I'm
looking into the possiblity of switching back to what everyone else does
for RHEL-11, but not sure if that's gonna happen) and sysfs to get the
size. But I'm pretty sure we could solve it, and it seems like this
issue, if we just did the same thing when we found a changed WWID in
uev_update_path() as we do when we find it everywhere else in the code,
basically handle_path_wwid_change() but using the new uev->udev. We
remove the path and trigger a rescan and a new uevent, and we don't go
into uev_add_path() at all. This will admittedly take even more time for
the path to get dealt with than my option 4, if that's what you were
originally objecting to Martin. But that should update the values in
sysfs, so the new uevent sees the new info. Then, this gets handled like
every new path addition. (BTW, setting purge_disconnected made the issue
I mentioned above unreproducible in the customer's setup.  Thanks for
that!)

I'm not horribly against option 2, but unless I'm missing something, the
only thing it buys us is the path getting re-added a bit faster, at the
expense of more code complexity. Either option 4 or 5 seems good to me.

-Ben
 
> Personally my favourite is now 2), possibly with extending the wait time for
> the checker a bit more, as noted in the previous review.
> 
> I'd like to see Ben's opinion on this, too.
> 
> -- 
> Martin Wilck <mwilck@suse.com>

