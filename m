Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334902;
	b=4nWk79R+bAvapBnpfzWQtZ0wrqzoKnuhy5GaSz5s51gtWNaBRnenc3NMn1A7yjqOISrr
	 IvV6VZ+V0z2DwT5vMAwaz0Fbm1/gHTGc10jcqSz3/YMOuTmHYHhiVxNpoqaDSZXeezFK5
	 chOhvMxXnBFGMYFfi2wKrkhiBspXCijOieKQC/N0pv3Ccpmw1XCGc6kvisNsfGk70qUjk
	 x3g0UF8jTW9VkGIleMae3E/rFQxLw8dv48O+MEi9lxglJD8StscyKPu5Kr1cQOD734Cxd
	 c0lbdo2xCFqlOFscmcjdZKZfkzNcvfkZRuAHYTAF4sOshrQrDqPIJLe/j7X46R0pFjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334902;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:
	 X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=B/ODE6gRX1KjeZvlg7rOzkvyrm4LK1I7cpawyOEVnLE=;
	b=Wl68/uFp6t49XbgE9dCAzQJcNhA6ocM1vSKndMbaJmskGLDSUAGYzlqTGFkFAQJIodPf
	 kCDOlhR0OyI+lE+rcURpawGkpyY1ICRhcUSgKKToKl7NwHZG5DziqpS5uLU2NCT35oyMx
	 6IMBrNMrqA8tqrtlo+8fLHumH8u+GSwtcK/w4YMmCCw/3p2zecS4CMxr6lrONa17oeQo0
	 HCs4xCeDRnfv46zk8WziPd4c2V+OmLKbZW9toxgyItLfLqLGrWQ9p8wJo5cIuUyarOsQh
	 sY+IASZlnB8HxUPsbFWYE4p1LNGsgGaN5LcrfSjLNm0wvE7PGPSGP/tx0P7dGG9JiDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="c5NQ/X7k";
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="c5NQ/X7k";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C112606A31D
	for <dm-devel@lists.linux.dev>; Tue, 15 Dec 2026 11:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C112606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=c5NQ/X7k;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=c5NQ/X7k
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 89BA21F385;
	Tue, 15 Dec 2026 11:41:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797334899; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=B/ODE6gRX1KjeZvlg7rOzkvyrm4LK1I7cpawyOEVnLE=;
	b=c5NQ/X7k2gXfeSlKvl0Lw8runl3dNA2f8Ym8mtx6jg0AIP4IhFr49e+64aa5gQnLMKu0jh
	w/P4n4v2SdL2Q6SuNxeQQEfsjgrkXXFX1C5KS/wO05UmvQd/usoSXQkq+RzzkFz1nPXSz+
	ffEWaxPtvSogAT5lpzX/MS7FEqVR9g0=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b="c5NQ/X7k"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797334899; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=B/ODE6gRX1KjeZvlg7rOzkvyrm4LK1I7cpawyOEVnLE=;
	b=c5NQ/X7k2gXfeSlKvl0Lw8runl3dNA2f8Ym8mtx6jg0AIP4IhFr49e+64aa5gQnLMKu0jh
	w/P4n4v2SdL2Q6SuNxeQQEfsjgrkXXFX1C5KS/wO05UmvQd/usoSXQkq+RzzkFz1nPXSz+
	ffEWaxPtvSogAT5lpzX/MS7FEqVR9g0=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5A6D413408;
	Tue, 15 Dec 2026 11:41:39 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id gCoZEnMnIWvdLwAAD6G6ig
	(envelope-from <mwilck@suse.com>); Tue, 15 Dec 2026 11:41:39 +0000
Message-ID: <74f699076a073b78c21d36b9d339f6ec33616de3.camel@suse.com>
Subject: Re: [PATCH 1/1] multipathd: add a flushing reload command
From: Martin Wilck <mwilck@suse.com>
To: Ganesh Andhale <gandhale@redhat.com>, Benjamin Marzinski
	 <bmarzins@redhat.com>
Cc: christophe.varoqui@opensvc.com, dm-devel@lists.linux.dev
Date: Tue, 15 Dec 2026 12:41:38 +0100
In-Reply-To: <CADDVwmAv4NWb90-_wPQutHWhL7VwL9dy_oQ18XTwZbTmKrp8EQ@mail.gmail.com>
References: <20261214172326.75443-1-gandhale@redhat.com>
	 <20261214172326.75443-2-gandhale@redhat.com> <ayBXDj4CHwQovgnS@redhat.com>
	 <CADDVwmCnrB=a5gtF6Kh3_5Hj7JmrpXvqgtOs0ssXLoPy556MMw@mail.gmail.com>
	 <CADDVwmAv4NWb90-_wPQutHWhL7VwL9dy_oQ18XTwZbTmKrp8EQ@mail.gmail.com>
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
X-Rspamd-Queue-Id: 89BA21F385
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email,suse.com:dkim];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.com:+]
X-Spam-Level: 
X-Spam-Score: -13.51

On Tue, 2026-12-15 at 14:15 +0530, Ganesh Andhale wrote:
> Hi Ben,
>=20
> Dm-devel rejected my resend because my mail client sent it with an
> HTML part. I will resend the patch as plain text.

I can see the v2, strangely with an earlier time stamp than your reply
here.

When you send a v2 next time, please use exactly the same subject line
for the cover letter (except for the "v2", of course), unless the
subject would be completely wrong (in which case it wouldn't be a v2,
anyway). You used "allow flushing reloads" for v1 and "support flushing
reloads" for v2. This confuses the "b4" tool, and myself, too.

In general, while basing series on the "queue" branch as pointed out by
Ben is preferred, series based on "tip" or "master" (aka
https://github.com/opensvc/multipath-tools) is also ok. But if you
don't use "queue" as base, please indicate that in the cover letter.

Martin

--=20
Dr. Martin Wilck <mwilck@suse.com>
SUSE Software Solutions Germany GmbH, Frankenstr. 146, 90461 N=C3=BCrnberg,
Germany
Gesch=C3=A4ftsf=C3=BChrer: Stefan Gaiser, Jochen Jaser, Abhinav Puri (HRB
36809,AG N=C3=BCrnberg)
