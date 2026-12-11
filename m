Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797030712;
	b=iVZ53ru6S8ouz0dzlvupwMz/h7OhoG8qbHDE6gJyhGxjrroESPOpz8J7iuZ2SLTq/f0u
	 8RmwQNrSOUURswNdi2/9FKlUgkIY8BtM/WloEtOiwmEkh13fynn58yAKYcwBS2la3NE3v
	 zs5hntyvQLgjv8RbtOREHcxdBmh/1OP/T6O/9m2xuqlsS1UczuSvQm3h2bFrf19ojuWP9
	 SVHqQa4440kAxK5S52AFbLL8k7DbAIUEDVLUnW1j6rP83SSI73VNNQ7KGOkAxhlFK3QaB
	 /DT1P+NHSRKluhokx+Qw4RXokB1ygefcq7cLHVYNKThgZJNnNWypj+MtnSnhrJ4m54Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030712;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=MRFAcvQicpzXdTO6+6o5r3htwSLHS5N7C2v2gQYoToI=;
	b=3C8Ifhstzrhd6e/xpO4s0JFm1TrdnmR8HnDsuFCxvvzWKvQm5oom7/5qgFJ7N+gFIidB
	 7QAFQyAokIMW/O70p+UvqISGaevCUBPkayD4lphDWIYhQJzQZFKXmFmNp5j6epa0hbdpj
	 D4P7OrmV9YgjQM25ErPYBsRt1U0hpDodMp/KLmrffOiqH6kg8dojdSTrZjheIKj7Rtyay
	 5ILonosN9a4UKXtcfxCXrqFO6tFCPmE3St0rKg0MR7snPzsq8UIs8vtZB81QVX0nCznAu
	 FmPJZlAGvvqO260TnIfH2JLzISwHpF+iC6qgqkIZjKUBTJh57xvFy0vJfd0Za0vb7Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=KmhowaZH;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=KmhowaZH;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9599606A31A
	for <dm-devel@lists.linux.dev>; Fri, 11 Dec 2026 23:11:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9599606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=KmhowaZH;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=KmhowaZH
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id C553B1FB1F;
	Fri, 11 Dec 2026 23:11:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797030709; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MRFAcvQicpzXdTO6+6o5r3htwSLHS5N7C2v2gQYoToI=;
	b=KmhowaZHxv9MYyMZy2OfKM/2rWUJbWI+gjBfl45pqLC5n92laPJgLd25lIUIRZRMM2SELo
	qKXZHreSZ5THUUK60r4F03GWpw/0bIhdky/LSQgnfDvQ61w6lQ6vv1GNqda0BuiMR5kqqy
	yj+NwI8hu2vKoEhllSNGCZakUfTnaSE=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797030709; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MRFAcvQicpzXdTO6+6o5r3htwSLHS5N7C2v2gQYoToI=;
	b=KmhowaZHxv9MYyMZy2OfKM/2rWUJbWI+gjBfl45pqLC5n92laPJgLd25lIUIRZRMM2SELo
	qKXZHreSZ5THUUK60r4F03GWpw/0bIhdky/LSQgnfDvQ61w6lQ6vv1GNqda0BuiMR5kqqy
	yj+NwI8hu2vKoEhllSNGCZakUfTnaSE=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 82F0713316;
	Fri, 11 Dec 2026 23:11:49 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 3mH1FjWDHGsHXgAAD6G6ig
	(envelope-from <mwilck@suse.com>); Fri, 11 Dec 2026 23:11:49 +0000
Message-ID: <465bddc027cc06d4e1d24dbff5e7a56f24a01c24.camel@suse.com>
Subject: Re: [PATCH v6 1/1] multipathd: recheck WWIDs of re-added paths with
 the device
From: Martin Wilck <mwilck@suse.com>
To: Brian Bunker <brian@purestorage.com>, Benjamin Marzinski
	 <bmarzins@redhat.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>, 
	dm-devel@lists.linux.dev
Date: Sat, 12 Dec 2026 00:11:48 +0100
In-Reply-To: <20261211215214.36725-1-brian@purestorage.com>
References: <20261209223621.78026-2-brian@purestorage.com>
	 <179701111891.19739.17527202704524177621.b4-review@b4>
	 <axxrVD7gocZvM-bg@redhat.com>
	 <20261211215214.36725-1-brian@purestorage.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Spam-Flag: NO
X-Spam-Score: -13.30
X-Spamd-Result: default: False [-13.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 

On Fri, 2026-12-11 at 13:52 -0800, Brian Bunker wrote:
> On Fri, 2026-12-11, Benjamin Marzinski wrote:
>=20
>=20
> > > 1. treat this path as uninitialized: clear pp->wwid and set
> > > pp->initialized =3D INIT_MISSING_UDEV, pp->tick =3D retrigger_delay.
>=20
> This is my preference for a PATH_PENDING path. It is the same thing
> we
> already do when the device doesn't confirm the WWID, so a pending
> path
> would go through that branch and the add_when_online change goes
> away. The
> cost is one retrigger_delay and a retrigger, and it uses up one of
> the
> path's retrigger_tries, which is one more reason for the pp-
> >retriggers
> reset we talked about earlier.

Then that's what we should settle on for now.

We might consider waiting a bit more for the path to come up before we
do this, though (10 ms, say). The added complexity for that is minimal,
we just need to copy the code from pathinfo() (checker_need_wait()).

> >=20
>=20
> [...]
> > 5. [...] if we just did the same thing when we found a changed WWID
> > in
> > uev_update_path() as we do when we find it everywhere else in the
> > code,
> > basically handle_path_wwid_change() but using the new uev->udev. We
> > remove the path and trigger a rescan and a new uevent, and we don't
> > go
> > into uev_add_path() at all.
>=20
> I like this too, and it would also handle the remapped-LUN case you
> described, where the size in sysfs was stale, which the SG_IO check
> doesn't. It also makes the check in
> ev_add_path() unnecessary. But it changes how a changed WWID is
> handled
> for everyone, not only with recheck_wwid, and I haven't tested it
> against
> the failover sequence this patch came from. Could we take the small
> fix
> now, option 1 for pending paths, and look at 5 as a separate series?
> Or, if you'd both rather go straight to 5, I can work on that
> instead.
>=20

We're already through 6 iterations of this patch. If we are all fine
with option 1. above, then I would prefer that over implementing yet a
new solution. We can do this later.

Thanks!
Martin

--=20
Dr. Martin Wilck <mwilck@suse.com>
SUSE Software Solutions Germany GmbH, Frankenstr. 146, 90461 N=C3=BCrnberg,
Germany
Gesch=C3=A4ftsf=C3=BChrer: Stefan Gaiser, Jochen Jaser, Abhinav Puri (HRB
36809,AG N=C3=BCrnberg)
