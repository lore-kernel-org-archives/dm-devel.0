Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237201;
	b=RFTPKDt7kuZMKcMs8WxUEnLS7L496f0clNGh0yI6iu+VZrX1MG/MTuFDl1uDW6CBHvlc
	 kVQKbye3FzRk+NnuElYRUcYFIgAT9RTESdwUhGDVlTMW8gEYGQ9TsNjI22T6O4mJCC0Fx
	 oj1+jxNeFLVh8M8FiWauJU/EhNMPOKR1ZFIw9VrgtTpmhXAfHDKaLf57EdFr2LaKTtixf
	 JTy3NMJftcct/kQSAoM+uS85oDtWRdR/wWT3sH0lBP1kvBl+k6sPasQvYlgIunqs5vOJr
	 zLZ5kfEK2bR8bxA4RKIUqPmTdsNvNhSOFNz+YSFigPlP3ob8zIYtnTrKlkjaopZFMvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237201;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=28w0+Ob8L29fEmmtQQP6gXKJYhNjJxAOJZWV060Eaf8=;
	b=iNxzQHJuPdXm8BZnz9fu7uzxnkamINkz7n2oRxLHKQv2Bk5BMVu0vZ+ynyA91SCgrsFc
	 37wMIqGU0qd3ilM2oSk4edbCS1TXvdDb8iiVoFS3fm418gWOEmezdBnQhSRfwOAkDdT8s
	 vvTTe1UPeuQ0WJwBtAV9ILNw66gTaJ9qX1W1ndf6BVzWGga4dESCioQyHboHly6VTDzyX
	 ieUoLChtVWgCZoYEZEyKhrBH728BjyN01oQ/cinRrwhug6TYKKb9KClY/avEA4kPUSaiw
	 DRjTIROnWtCs5XLTqudKrpc+q/wDOoJbKOh387t2zCvOu7QyduTJtLbDd+8ontJVFjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Mtb0UpVk;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=EvnOfRHt;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24FA606A31D
	for <dm-devel@lists.linux.dev>; Mon, 14 Dec 2026 08:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D24FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Mtb0UpVk;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=EvnOfRHt
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 23EE722CC9;
	Mon, 14 Dec 2026 08:33:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797237198; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=28w0+Ob8L29fEmmtQQP6gXKJYhNjJxAOJZWV060Eaf8=;
	b=Mtb0UpVkiHk6N4M4PKpm3GuLvgZjNU6zuPFqxpk2xTbqTcHW2pEFRIdMkkBsVNQ3awiCds
	Y1aydfXTCjJnRi0shlC0ZWWSgKfXwi1wly9EvPX6qPME9JKVTFcPGg7dHzSHlhajodO/64
	xTTCTOjJocpeTkC1cLwg/CowJUf1syM=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1797237197; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=28w0+Ob8L29fEmmtQQP6gXKJYhNjJxAOJZWV060Eaf8=;
	b=EvnOfRHt9Wq59dMU626IFJWuI0ICgZruq4phYNWWNuFV3+pea1njISL/0Td8Yqv9fxrHrA
	cpDDjHer6yXQ7Nlqt1OjiVX+X1FkucFIIiUwpJHLj/2zgn/z7TXqTN7TGdu/xaN2x9mzxE
	9Yhkeq1OIxrvnC83nIpruW4p/BCiKbo=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B4A1F134E6;
	Mon, 14 Dec 2026 08:33:14 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id NHr0GcqpH2tvIgAAD6G6ig
	(envelope-from <mwilck@suse.com>); Mon, 14 Dec 2026 08:33:14 +0000
Message-ID: <00979c7838ee899325fa676dbda188958aebcc33.camel@suse.com>
Subject: Re: [PATCH v4 2/5] libmultipath: unmangle WWIDs if necessary
From: Martin Wilck <mwilck@suse.com>
To: Benjamin Marzinski <bmarzins@redhat.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>, 
	dm-devel@lists.linux.dev
Date: Mon, 14 Dec 2026 09:33:12 +0100
In-Reply-To: <axyV8L5B16hypPFP@redhat.com>
References: <20261210225456.142668-1-mwilck@suse.com>
	 <20261210225456.142668-3-mwilck@suse.com> <axyV8L5B16hypPFP@redhat.com>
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
X-Spamd-Result: default: False [-13.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-0.999];
	MIME_GOOD(-0.10)[text/plain];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -13.30
X-Spam-Flag: NO
X-Spam-Level: 

On Fri, 2026-12-11 at 19:31 -0500, Benjamin Marzinski wrote:
> On Thu, Dec 10, 2026 at 11:54:52PM +0100, Martin Wilck wrote:
> > Recent vulnerability reports have modified the output of sg_inq for
> > the the WWID in the udev property ID_SERIAL of certain devices [1],
> > for
> > cases in which the device-provided WWID contains characters that
> > are not
> > allowed in device nodes, such as comma or semicolon.
> >=20
> > This causes 2 problems for multipath-tools:
> >=20
> > 1) The WWID is now different than before, and doesn't match
> > existing
> > entries in /etc/multipath/wwids and /etc/multipath/bindings. This
> > can
> > cause multipath maps not to be assembled at all, in particular if
> > "find_multipaths strict" is set multipath.conf, or alias
> > mismatches.
> >=20
> > 2) In certain situations, multipath or multipathd determine the
> > WWID from
> > the map (DM_UUID) and not from the path. This happens e.g. when an
> > "add"
> > uevent is recevied for a map that has no known paths, or when
> > "multipath
> > -U" is run from udev rules. libdevmapper automatically "mangles"
> > device
> > UUIDs when it creates maps in order to avoid issues with illegal
> > characters
> > in device nodes or udev symlinks. When it reads the WWIDs back, it
> > "unmangles" these strings by default, meaning that a WWID that
> > actually
> > contains a mangled sequence such as `\x2c` will be returned with
> > this
> > sequence replaced by a comma [2]. This can cause mismatches between
> > map and
> > path WWID, with the effect that multipath or multipathd fail and
> > remove the
> > paths from the map. This happens for every path, making the map
> > unusable.
> >=20
> > Problem 2) could be fixed by explicitly requesting the unmangled
> > device-mapper UUID from device-mapper when gathering information
> > about a
> > map. But this leaves problem 1). Asking libdevmapper not to mangle
> > names
> > during device creation is another possibility, but it causes issues
> > with
> > udev symlink names etc. elsewhere, which we should strictly avoid.
> >=20
> > Instead, solve the issue by unmangling WWIDs in libmultipath. This
> > comes
> > with another problem: in libmultipath, we don't know for sure
> > whether or
> > not given WWID had been mangled by by udev or similar tools like
> > scsi_id or
> > sg_inq. We just query the ID_SERIAL udev property, which is set by
> > udev
> > rules from device properties, some of which (like T10 vendor ID and
> > SCSI
> > name string) are mangled by udev, and some not (like NAA
> > designators). Both
> > `uid_attribute` and the udev rules can be customized by users,
> > aggravating
> > the problem. Unmangling a WWID that hadn't been mangled in the
> > first place
> > causes other issues, and while highly unusual, it is not forbidden
> > that
> > e.g. the physical model ID contain `\xHH` character sequences.
> >=20
> > This patch therefore adopts a multi-stage approach, using
> > heuristics to
> > figure out how to handle a given WWID. The following principles are
> > important:
> >=20
> > a) libdevmapper refuses WWIDs that contain both disallowed
> > characters
> > (basically everthing except alphanumeric and a few special
> > characters) and
> > "mangled" hex-sequences of the form '\xHH', which it would apply
> > itself to
> > mangle such disallowed characters. This kind of "mixed" WWID needs
> > to be
> > avoided.
> >=20
> > b) libdevmapper mangles WWIDs by translating disallowed characters
> > to
> > '\xHH' sequences when communicating with the kernel, and unmangles
> > these
> > names again when it provides the data back to callers. This "round-
> > trip"
> > must leave the WWID unchanged. If the WWID used by multipathd
> > contains a
> > '\xHH' sequence, the "round-trip" will replace it by the unmangled
> > sequence, violating invariance and causing problem 2) above.
> > Therefore
> > WWIDs containing '\xHH' must be avoided.
> >=20
> > c) A change of mangling algorithm in udev (e.g. update of sg_inq to
> > a
> > version including commit 2fe1452) can cause a different WWID to be
> > obtained from udev. That may cause problem 1) above. With a) and b)
> > ensured, multipathd should try to find a matching WWID.
> >=20
> > d) SCSI name strings can be any valid UTF-8 string. In particular
> > they can
> > include '\xHH' sequences natively, which can confuse the algorithm.
> > This
> > should be handled as gracefully as possible.
> >=20
> > This leads to the following algorithm:
> >=20
> > 1. If the WWID contains a forbidden character, it can't be mangled
> > by sg_inq,
> > use the original WWID. Unlike libdevmapper, non-ASCII UTF-8
> > characters (with bit 7 set) are not treated as forbidden. Rejecting
> > these
> > characters would break the name-mangling of scsi_id.
> >=20
> > 1a. (special case of 1.) if the WWID contains a sequence '\x..'
> > where '\x'
> > is not followed by a valid 2-digit hex number, use the original
> > (note: this
> > is a pathological case, the resulting WWID will be rejected by
> > libdevmapper).
> >=20
> > 1b. (special case of 1.) if it contains forbidden characters _and_
> > valid
> > '\xHH' sequences, it will be rejected by libdm. In this case,
> > replace the
> > forbidden characters with '_', and use the unmangled WWID.
> >=20
> > 2. If it doesn't contain a `\xHH` sequence, it isn't mangled, use
> > original.
> >=20
> > 3. If the unmangled WWID is known in the WWIDs file, use it.
> >=20
> > 4. If the original WWID is known in the WWIDs file, use it.
> >=20
> > 5. If in doubt, use the unmangled WWID (after 3. we know that it
> > contains a
> > '\xHH' sequence).
> >=20
> > IOW, option 5) is applied when a WWID is encountered that contains
> > no
> > forbidden characters and at least one `\xHH` sequence, and which
> > doesn't
> > appear in the WWIDs file in either unmangled or not-unmangled form.
> > This
> > can still be wrong in unusual circumstances, but as the WWID
> > appears
> > to be new, it shouldn't cause disruption as in case 2) above.
> >=20
> > The unmangled WWID can contain characters which are not in udev's
> > whitelist. This patch again "mangles" only unprintable characters
> > to `_`,
> > in order to avoid issues with symlink names. Whether or not that's
> > correct
> > is debatable, but as it occurs before map creation, it's unlikely
> > to cause
> > problems. In accordance with systemd code, multi-byte unicode (UTF-
> > 8)
> > characters are not mangled.
> >=20
> > [1] sg3_utils commit 2fe1452 ("sg_inq: --export output conformance
> > for SCSI
> > name string and ATA fields (github: PR #83); Apply udev-conforming
> > character encoding to VPD 0x83 designator type 8 (SCSI name string)
> > and the
> > T10 vendor ID ATA subfield, matching the encoding already used by
> > designator types 0 and 1 since commit 4d770f1")
> >=20
> > [2] See e.g. the documentation for the --manglename option in
> > dmsetup(8).
> >=20
> > Signed-off-by: Martin Wilck <mwilck@suse.com>
> > Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
> > ---
> > =C2=A0libmultipath/discovery.c | 135
> > +++++++++++++++++++++++++++++++++++++--
> > =C2=A0libmultipath/discovery.h |=C2=A0=C2=A0 1 +
> > =C2=A02 files changed, 132 insertions(+), 4 deletions(-)
> >=20
> > diff --git a/libmultipath/discovery.c b/libmultipath/discovery.c
> > index 344da19..d09db25 100644
> > --- a/libmultipath/discovery.c
> > +++ b/libmultipath/discovery.c
> >=20
> [...]
> > +/*
> > + * If s points to a valid mangle sequence "\xHH", return the value
> > of HH,
> > + * otherwise -1. end points to the terminating NUL of the string.
> > + * udev mangling always outputs 2-digit hex numbers.
> > + */
> > +static int parse_mangle_seq(const char *s, const char *end)
> > +{
> > +=09char hex[3];
> > +
> > +=09if (s + 4 > end || s[0] !=3D '\\' || s[1] !=3D 'x' ||
> > +=09=C2=A0=C2=A0=C2=A0 sscanf(s + 2, "%2[A-Fa-f0-9]", hex) !=3D 1 ||
> > strlen(hex) !=3D 2)
> > +=09=09return -1;
> > +=09return strtol(hex, NULL, 16);
> > +}
> > +
> > +/* Allow non-ascii unicode, but avoid non-printable characters */
> > +static char unmangled_char(int c)
> > +{
> > +=09return (c & 0x80) || isprint(c) ? c : '_';
> > +}
> > +
> > +size_t maybe_unmangle_wwid(char new_wwid[WWID_SIZE], const char
> > *wwid)
> > +{
> > +=09char buf[WWID_SIZE], *dst;
> > +=09const char *src, *end;
> > +=09bool mangled =3D false, invalid =3D false, bad =3D false;
> > +=09bool keep_invalid =3D true;
> > +=09size_t rc;
> > +
> > +=09if (!wwid) {
> > +=09=09*new_wwid =3D '\0';
> > +=09=09return 0;
> > +=09}
> > +
> > +=09/* the length of the string might be > WWID_SIZE - 1 */
> > +=09end =3D wwid + strlen(wwid);
> > +=09/*
> > +=09 * A correctly mangled string doesn't contain invalid
> > characters.
> > +=09 * In particular, if the original string contained `\xXY`,
> > it will
> > +=09 * itself be mangled to '\x5cxXY`.
> > +=09 */
> > +=09/* clang-format off */
> > +repeat:
> > +=09for (src =3D wwid, dst =3D buf;
> > +=09=C2=A0=C2=A0=C2=A0=C2=A0 dst - buf < WWID_SIZE - 1 && *src;
> > +=09=C2=A0=C2=A0=C2=A0=C2=A0 src++, dst++) {
> > +=09=09/*clang-format on */
> > +=09=09int c;
> > +
> > +=09=09if (_is_whitelisted_char(*src)) {
> > +=09=09=09*dst =3D *src;
> > +=09=09=09continue;
> > +=09=09}
> > +=09=09if (*src =3D=3D '\\') {
> > +=09=09=09c =3D parse_mangle_seq(src, end);
> > +=09=09=09if (c =3D=3D -1) {
> > +=09=09=09=09condlog(3, "%s: wwid \"%s\"
> > contains invalid mangle sequence \"%s\"",
> > +=09=09=09=09=09__func__, wwid, src);
> > +=09=09=09=09bad =3D true;
> > +=09=09=09=09break;
> > +=09=09=09}
> > +=09=09=09mangled =3D true;
> > +=09=09=09/*
> > +=09=09=09 * Set src to the last character of
> > '\xHH'. The src++
> > +=09=09=09 * in the loop above will move to the char
> > after it.
> > +=09=09=09 */
> > +=09=09=09src +=3D 3;
> > +=09=09=09*dst =3D unmangled_char(c);
> > +=09=09} else {
> > +=09=09=09if (keep_invalid) {
> > +=09=09=09=09if (!invalid)
> > +=09=09=09=09=09condlog(3, "%s: wwid
> > \"%s\" contains illegal character '%02x'",
> > +=09=09=09=09=09=09__func__, wwid,
> > (unsigned char)*src);
> > +=09=09=09=09invalid =3D true;
> > +=09=09=09}
> > +=09=09=09*dst =3D '_';
>=20
> If keep_invalid is set, we shouldn't set *dst to '_', we should set
> it
> to *src, right?

It doesn't matter, because if invalid is true, we won't use the content
of "buf". v3 and earlier had a `break` here. In v4 we keep running
through the loop in order to see if there is also a '\xHH' sequence in
the string. It's arguably confusing with a boolean called
"keep_invalid". If you can think of a better name, let me know. My
first attempt used the name "underscore" (with inverted meaning), but I
didn't find that satisfactory, either.

Regards
Martin

---
SUSE Software Solutions Germany GmbH, Frankenstr. 146, 90461 N=C3=BCrnberg,
Germany
Gesch=C3=A4ftsf=C3=BChrer: Stefan Gaiser, Jochen Jaser, Abhinav Puri (HRB
36809,AG N=C3=BCrnberg)
