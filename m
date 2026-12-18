Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636928;
	b=GH2GIJkOAg6INQoX6kS1JE5BRgOjEQXZDrP3eSCdrht0CAF2mU7sXKkzCql/1eX1cqxm
	 t1Ut+ouato5+SAMbHptqCvABuTzMAqC+E4hKAvvfSIRatOzODNqNtLOmprn8c36AdbAL2
	 W8s509IxZXEh3hTprVYGMPjcyYSDD9M+lpvzW0tJmkghGtT+IvOVAUOAnQM28kHuerQDp
	 avJuESS83yMyoAbh95vyjoS0xBHyhPJ0xqkD+wiN0mZj1Gk86jyWeR6AIVs0027ZsDQQJ
	 fQoYiO0myVDBkue3+y4zKdyhTWny5JbCpLMnWRSKzSrA5BaZMWssKic8zGbahFRBx1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636928;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Message-ID:Subject:From:To:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:
	 X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=BCMrL3AOkymWW5iyP+qvOFc3q2cwlEnFXamnjrnSmuA=;
	b=HtDbxVSMgkUVCMhBSsax3n9BRdrjGkAV/6HaVSIJgcO9RyWQmdd9/00iRCoIHWtbPRG9
	 rtK/OC4RURrHST2UTY86wpgXNwYgu3vvsWc4TJwI8DNMw7OicdwPmiC64nQ9CIGMPyaSU
	 BHOIzUVtrM6JXzkGsqRAhec98EFbSymyYuDIhAVw+NTXHrdjduSQd7OqyKCHE/h4IXxdX
	 fosH8FJ/L5tOomOOYLpwQvTpVaerqhaQ+mE5aZwhwYM5ZRu0m1mxUXZJUJML0qyPXxcUn
	 spK7ddc0Gsyn4Id/OQL889/VV8QQhaxjN1IZSzXO4B5CPrutz9ltQdauYAvp73GYGvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=r7vewqeW;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=r7vewqeW;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC05606A32D
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 23:35:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AC05606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=r7vewqeW;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=r7vewqeW
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 4FD111FAB3
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 23:35:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797636926; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BCMrL3AOkymWW5iyP+qvOFc3q2cwlEnFXamnjrnSmuA=;
	b=r7vewqeWTnsfANXtfMYh/XPjraB2yM8KUnpo2OgAMgvAyk50zIxObCqBc3Ng9shunPHO/0
	vWzH2GR6ebho41OhgKa2SCNjpNHFXBNm7WUgH4AduAl689LbBe0pWg28sv2lzK+ek51F3E
	d+qWiTbXNfeorKY0XTOrBpghmx3Afz0=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=r7vewqeW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797636926; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BCMrL3AOkymWW5iyP+qvOFc3q2cwlEnFXamnjrnSmuA=;
	b=r7vewqeWTnsfANXtfMYh/XPjraB2yM8KUnpo2OgAMgvAyk50zIxObCqBc3Ng9shunPHO/0
	vWzH2GR6ebho41OhgKa2SCNjpNHFXBNm7WUgH4AduAl689LbBe0pWg28sv2lzK+ek51F3E
	d+qWiTbXNfeorKY0XTOrBpghmx3Afz0=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2DF531348F
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 23:35:26 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id f0lQBz7DJWvUAgAAD6G6ig
	(envelope-from <mwilck@suse.com>)
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 23:35:26 +0000
Message-ID: <ee62f14fc8cbc92f28292117573f8b61dd148173.camel@suse.com>
Subject: Re: [PATCH v4 2/5] libmultipath: unmangle WWIDs if necessary
From: Martin Wilck <mwilck@suse.com>
To: dm-devel@lists.linux.dev
Date: Sat, 19 Dec 2026 00:35:25 +0100
In-Reply-To: <ayAX8RLQTq80xysX@redhat.com>
References: <20261210225456.142668-1-mwilck@suse.com>
	 <20261210225456.142668-3-mwilck@suse.com> <axyV8L5B16hypPFP@redhat.com>
	 <00979c7838ee899325fa676dbda188958aebcc33.camel@suse.com>
	 <ayAX8RLQTq80xysX@redhat.com>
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
X-Spamd-Result: default: False [-13.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:dkim,suse.com:email];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_ONE(0.00)[1];
	ARC_NA(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[suse.com:dkim];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[dm-devel@lists.linux.dev];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DKIM_TRACE(0.00)[suse.com:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 4FD111FAB3
X-Spam-Flag: NO

On Mon, 2026-12-14 at 11:23 -0500, Benjamin Marzinski wrote:
> On Mon, Dec 14, 2026 at 09:33:12AM +0100, Martin Wilck wrote:
> > On Fri, 2026-12-11 at 19:31 -0500, Benjamin Marzinski wrote:
> > > On Thu, Dec 10, 2026 at 11:54:52PM +0100, Martin Wilck wrote:
>=20
> [...]
>=20
> > > > +repeat:
> > > > +=09for (src =3D wwid, dst =3D buf;
> > > > +=09=C2=A0=C2=A0=C2=A0=C2=A0 dst - buf < WWID_SIZE - 1 && *src;
> > > > +=09=C2=A0=C2=A0=C2=A0=C2=A0 src++, dst++) {
> > > > +=09=09/*clang-format on */
> > > > +=09=09int c;
> > > > +
> > > > +=09=09if (_is_whitelisted_char(*src)) {
> > > > +=09=09=09*dst =3D *src;
> > > > +=09=09=09continue;
> > > > +=09=09}
> > > > +=09=09if (*src =3D=3D '\\') {
> > > > +=09=09=09c =3D parse_mangle_seq(src, end);
> > > > +=09=09=09if (c =3D=3D -1) {
> > > > +=09=09=09=09condlog(3, "%s: wwid \"%s\"
> > > > contains invalid mangle sequence \"%s\"",
> > > > +=09=09=09=09=09__func__, wwid, src);
> > > > +=09=09=09=09bad =3D true;
> > > > +=09=09=09=09break;
> > > > +=09=09=09}
> > > > +=09=09=09mangled =3D true;
> > > > +=09=09=09/*
> > > > +=09=09=09 * Set src to the last character of
> > > > '\xHH'. The src++
> > > > +=09=09=09 * in the loop above will move to the
> > > > char
> > > > after it.
> > > > +=09=09=09 */
> > > > +=09=09=09src +=3D 3;
> > > > +=09=09=09*dst =3D unmangled_char(c);
> > > > +=09=09} else {
> > > > +=09=09=09if (keep_invalid) {
> > > > +=09=09=09=09if (!invalid)
> > > > +=09=09=09=09=09condlog(3, "%s: wwid
> > > > \"%s\" contains illegal character '%02x'",
> > > > +=09=09=09=09=09=09__func__,
> > > > wwid,
> > > > (unsigned char)*src);
> > > > +=09=09=09=09invalid =3D true;
> > > > +=09=09=09}
> > > > +=09=09=09*dst =3D '_';
> > >=20
> > > If keep_invalid is set, we shouldn't set *dst to '_', we should
> > > set
> > > it
> > > to *src, right?
> >=20
> > It doesn't matter, because if invalid is true, we won't use the
> > content
> > of "buf". v3 and earlier had a `break` here. In v4 we keep running
> > through the loop in order to see if there is also a '\xHH' sequence
> > in
> > the string. It's arguably confusing with a boolean called
> > "keep_invalid". If you can think of a better name, let me know. My
> > first attempt used the name "underscore" (with inverted meaning),
> > but I
> > didn't find that satisfactory, either.
>=20
> O.k. Maybe I'm just being really slow here. But I'm actually not sure
> why we need keep_invalid at all.
>=20
> At the end of this loop, buf will be the same regardless of whether
> or
> not keep_invalid is true. All non-whitelist, non-mangled characters
> will
> be replaced with '_'. The only difference is that, if keep_invalid is
> true and you encountered an invalid character, you will set invalid
> to
> true.
>=20
> If you also encountered a mangled sequence, you will have (invalid &&
> mangled). In this case you will repeat the loop with keep_invalid set
> to
> false. After the repeat, the contents of buf will remain the same,
> but
> invalid will be false. Instead of looping, you could just set invalid
> to
> false if mangled is true.
>=20
> If I understand correctly, you do this because dm can't accept both
> an
> invalid character and a mangled character, so even though your Rule 1
> says to use the original WWID when you find an invalid character, you
> can't if there's also a mangled character (unless the original WWID
> is
> in the wwids file, which means that dm did accept it after-all).
>=20
> Do I have this right?=20

Yes, you're absolutely right. Unfortunately my mail filter had moved
your reply into the wrong folder.

I'll send a v5.

Martin

--=20
Dr. Martin Wilck <mwilck@suse.com>
SUSE Software Solutions Germany GmbH, Frankenstr. 146, 90461 N=C3=BCrnberg,
Germany
Gesch=C3=A4ftsf=C3=BChrer: Stefan Gaiser, Jochen Jaser, Abhinav Puri (HRB
36809,AG N=C3=BCrnberg)
